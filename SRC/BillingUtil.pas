unit BillingUtil;

interface
uses Classes,DB,DBTables,Dialogs,Variants,IniFiles,SysUtils;
  //SQL을 실행하는 함수
  Function UOpenSQL(Var qyTmp :TQuery; sSQL:String;vParam : Array of Variant):Boolean;
  //SQL을 Insert, Delete, Update 하는 함수
  Procedure UExecSQL(qyT : TQuery; sSQL:String;vParam : Array Of Variant);
  //세금계산서의 일련번호1, 일련번호2 가져오기.
  Function UGetTaxNKey(qyT : TQuery;sAPP_DATE,sPRJCODE:String;var nKey:Array of Integer):Boolean;
  //거래명세서의 일련번호1, 일련번호2 가져오기.
  Function UGetOrderNKey(qyTmp : TQuery;sAPP_DATE,sPRJCODE:String;var nKey:Array of Integer):Boolean;
  //거래명세서 상세내역의 일련번호 가져오기.
  Function UGetOrdDetNKey(qyTmp : TQuery;sAPP_DATE:String;nKey:Array of Integer):Integer;
  //세금계산서 상세내역의 일련번호 가져오기.
  Function UGetTaxDetNKey(qyTmp : TQuery;sAPP_DATE:String;nKey:Array of Integer):Integer;
  //구분자 앞에 있는 프로젝트 코드를 가져온다.
  function UGetPRJCODE(sText:String;sDeli:String=':'):String;
  //특정섹션 내에 해당키값의 문자열 가져오기
  function Read2Data(section,key:String):String;
  //StartTransaction
  Procedure UStartTransaction;
  //commit
  Procedure UCommit;
  //rollback
  Procedure URollback;
  //TdataBase에 서버, Id, password로 연결 정보 바꿔서연결하기
  procedure DbConnect(var db:TDataBase; serverName, userId, password:String);
implementation
uses main;

//TdataBase에 서버, Id, password로 연결 정보 바꿔서연결하기
procedure DbConnect(var db:TDataBase; serverName, userId, password:String);
begin
	db.Connected := false;
  db.Params.Strings[db.params.IndexOfName('SERVER NAME')] := 'SERVER NAME='+serverName;
  db.Params.Strings[db.params.IndexOfName('USER NAME')] := 'USER NAME='+userId;
  db.Params.Strings[db.params.IndexOfName('PASSWORD')] := 'PASSWORD='+password;
  db.Connected := true;
end;
//특정섹션 내에 해당키값의 문자열 가져오기
function Read2Data(section,key:String):String;
var ini : TIniFile;
begin
  ini := TIniFile.create(fmMain.exepath+'DBConf.ini');
  try
		result := ini.ReadString(section, key,'');
  finally
  	ini.Free;
  end;
end;

//구분자 앞에 있는 프로젝트 코드를 가져온다.
function UGetPRJCODE(sText:String;sDeli:String=':'):String;
begin
  Result := Copy(sText, 1, Pos(sDeli,sText)-1);
end;
//SQL을 실행하는 함수
Function UOpenSQL(Var qyTmp :TQuery; sSQL:String; vParam : Array of Variant):Boolean;
var i : Integer;
begin
  try
    qyTmp.Close;
    qyTmp.SQL.Clear;
    qyTmp.SQL.Text := sSQL;
    qyTmp.ParamCheck := true;
    qyTmp.Params.ParseSQL(sSql,True) ;
    for i := 0 to High(vParam) do begin
      qyTmp.Params[i].Value:= vParam[i];
    end;
    qyTmp.Open;
    Result := True;
  except
    Result := False;
  end
end;
//SQL을 Insert, Delete, Update 하는 함수
Procedure UExecSQL(qyT : TQuery; sSQL:String;vParam : Array Of Variant);
var i : integer;
begin
    qyT.Close;
    qyT.SQL.Clear;
    qyT.SQL.Text := sSQL;
    qyT.ParamCheck := true;
    for i := 0 to High(vParam) do begin
      if (vParam[i] = null) then
        qyT.Params[i].Value:= ''
      else
        qyT.Params[i].Value:= vParam[i];
    end;
    qyT.ExecSQL;
end;
//세금계산서의 일련번호1, 일련번호2 가져오기.
Function UGetTaxNKey(qyT : TQuery;sAPP_DATE,sPRJCODE:String;var nKey:Array of Integer):Boolean;
Var sSql : String;
   nKey1,nKey2:integer;
begin
  sSql :='SELECT APP_DATE, NKEY1, NKEY2 FROM B2BPRJ WHERE PrjCode = :PRJCODe ';
  UOpenSql(qyT,sSql,[sPRJCODE]);
  if (qyT.RecordCount = 0 ) then begin
    result := false;
    Exit;
  end;
  nKey1 := qyT.FieldValues['NKey1'];
  //발행월이 프로젝트에 있는 거 보다 작으면 발행되어진 데이타에서 MAX값으로 추출..
  if (SAPP_DATE = qyT.FieldValues['APP_DATE']) then begin
    nKey2 := qyT.FieldValues['NKey2']+1;
  end else begin
    sSql :='SELECT MAX(SERIALNO2) NKEY2 FROM B2BTAX_LIST WHERE APP_DATE = :APP_DATE AND SERIALNO1=:SERIALNO1 ';
    UOpenSql(qyT,sSql,[SAPP_DATE,sPRJCODE]);
    if (qyT.FieldValues['NKey2']=null) then begin
      nKey2 := 1;
    end else begin
      nKey2 := qyT.FieldValues['NKey2']+1;
    end;
  end;
  //B2BPRJ에 업데이트 하기.
  sSql :='UPDATE B2BPRJ SET APP_DATE=:APP_DATE, NKEY2 =:NKEY2 WHERE PRJCODE = :PRJCODE';
  //Update 실패하면 rollback 시키고 취소한다..
  UExecSql(qyT,sSql,[sAPP_DATE,nKey2,sPRJCODE]);
  //저장.
  nKEY[0] := nKey1;
  nKEY[1] := nKey2;
  Result := true;
end;
//세금계산서 상세내역의 일련번호 가져오기.
Function UGetTaxDetNKey(qyTmp : TQuery;sAPP_DATE:String;nKey:Array of Integer):Integer;
var sTmp:String;
begin
  sTmp :='SELECT MAX(SERIALNO) SERIALNO FROM B2BTAX_DET WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
  UOpenSql(qyTmp,sTmp,[sApp_Date,nKey[0],nKey[1]]);
  if (qyTmp.FieldValues['SERIALNO'] = null ) then begin
    result := 1;
  end else begin
    result := qyTmp.FieldValues['SERIALNO']+1;
  end;
end;
//거래명세서 상세내역의 일련번호 가져오기.
Function UGetOrdDetNKey(qyTmp : TQuery;sAPP_DATE:String; nKey:Array of Integer):Integer;
var sTmp:String;
begin
  sTmp :='SELECT MAX(SERIALNO) SERIALNO FROM B2BORDER_DET WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
  UOpenSql(qyTmp,sTmp,[sApp_Date,nKey[0],nKey[1]]);
  if (qyTmp.FieldValues['SERIALNO'] = null ) then begin
    result := 1;
  end else begin
    result := qyTmp.FieldValues['SERIALNO']+1;
  end;
end;

//거래명세서의 일련번호1, 일련번호2 가져오기.
Function UGetOrderNKey(qyTmp : TQuery;sAPP_DATE,sPRJCODE:String;var nKey:Array of Integer):Boolean;
Var sSql : String;
   nKey1,nKey2:integer;
begin
  sSql :='SELECT APP_DATE, OKEY1, OKEY2 FROM B2BPRJ WHERE PrjCode = :PRJCODe ';
  UOpenSql(qyTmp,sSql,[sPRJCODE]);
  if (qyTmp.RecordCount = 0 ) then begin
    result := false;
    Exit;
  end;
  nKey1 := qyTmp.FieldValues['OKey1'];
  //발행월이 프로젝트에 있는 거 보다 작으면 발행되어진 데이타에서 MAX값으로 추출..
  if (SAPP_DATE = qyTmp.FieldValues['APP_DATE']) then begin
    nKey2 := qyTmp.FieldValues['OKey2']+1;
  end else begin
    sSql :='SELECT MAX(SERIALNO2) OKEY2 FROM B2BORDER_LIST'
          +' WHERE APP_DATE = :APP_DATE AND SERIALNO1=:SERIALNO1';
    UOpenSql(qyTmp,sSql,[sAPP_DATE,nKey1]);
    if (qyTmp.FieldValues['OKey2']=null) then begin
      nKey2 := 1;
    end else begin
      nKey2 := qyTmp.FieldValues['OKey2']+1;
    end;
  end;
  //B2BPRJ에 업데이트 하기.
  sSql :='UPDATE B2BPRJ SET APP_DATE=:APP_DATE, OKEY2 =:OKEY2 WHERE PRJCODE = :PRJCODE';
  //Update 실패하면 rollback 시키고 취소한다..
  UExecSql(qyTmp,sSql,[sAPP_DATE,nKey2,sPRJCODE]);
  //저장.
  nKEY[0] := nKey1;
  nKEY[1] := nKey2;
  Result := true;
end;
//StartTransaction
Procedure UStartTransaction;
begin
  fmMain.myBil.StartTransaction;
end;
//commit
Procedure UCommit;
begin
  fmMain.myBil.Commit;
end;
//rollback
Procedure URollback;
begin
  fmMain.myBil.Rollback;
end;
end.
