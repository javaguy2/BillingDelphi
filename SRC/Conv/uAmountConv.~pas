unit uAmountConv;

interface
uses Classes,DB,DBTables,SysUtils, Forms, MaskUtils,Dialogs, Controls;
  //송수신사용료 컨버젼..
  procedure executeConvert(sPRJCODE, sAPP_DATE:String);

  //기존 변환 정보가 있는지 확인..
  function checkAmount(sPRJCODE, sAPP_DATE:String):Boolean;
  //데이타 컨버젼이 되어 있는지 체크하여 데이타가 없으면 프로젝트 이름을 뿌려 준다.(통합발행인경우 여러프로젝트 이름일수 있다.)
  function checkUnity(sPRJCODE,sAPP_DATE:String):String;

	//거래명세서의 내역 추가하기.
  procedure uOrderList(sAPP_DATE:String;nKey:Array of Integer);
  //거래명세서의 기본 요금 추가하기.
  procedure uOrderDefAmount(sAPP_DATE:String;nKey:Array of Integer);
  //거래명세서의 유지보수금액 추가하기.
  procedure uOrderSupportAmount(sAPP_DATE:String;nKey:Array of Integer);
  //거래명세서의 상세내역 관리
  procedure uOrderDetailAmount(sAPP_DATE: String; nKey : Array of Integer);
  //거래명세서의 약정금액 추가하기.
  procedure uOrderSpecialAmount(sAPP_DATE:String;nKey:Array of Integer);
  //거래명세서의 상세내역 추가하는 쿼리.
  procedure uOrderDetailAmountInsert(vData:Variant);
  //거래명세서 금액 합계 및 상세내역 없는 항목 정리하기.
  procedure uOrderTotalAmount(sAPP_DATE:String; nKey:Array of Integer);

  //세금계산서 발행.
  procedure UTaxConv(sAPP_DATE:String;qyOrder:TQuery);


implementation

uses DBConv, BillingUtil, ADODB,main;

//송수신사용료 컨버젼..
procedure executeConvert(sPRJCODE, sAPP_DATE:String);
var sSql,sText: String;
   nKey : Array [0..1] of Integer;
begin
  fmDBCONV.pbDown.Min := 0;
  fmDBCONV.pbDown.Position := 0;
  Application.ProcessMessages;

  {******************************}
  if (checkAmount(sPRJCODE,  sAPP_DATE)) then begin
    MessageDlg(sAPP_DATE+'월 자료가 이미 존재합니다.'+#13+'기존 자료를 삭제하고 다시 진행하세요', mtInformation,[mbOk], 0);
    Exit;
  end;

  //데이타 컨버젼이 되어 있는지 체크하여 데이타가 없으면 프로젝트 이름을 뿌려 준다.(통합발행인경우 여러프로젝트 이름일수 있다.)
  sText := checkUnity(sPRJCODE,sAPP_DATE);
  if (sText>'') then begin
    MessageDlg(sText+' 프로젝트의 데이타 가져오기(변환)이 되어 있지 않아 발행할 수 없습니다.', mtInformation,[mbOk], 0);
    Exit;
  end;

  //현재 프로젝트의 거래처를 모두 가져온다.
  sSql := 'SELECT t.*, '
  			+ '				NVL ((SELECT prjcode|| ''_''||tpcode '
        + '       		FROM b2btp_unity '
        + '      WHERE dst_prjcode = t.prjcode AND dst_tpcode = t.tpcode), '
        + '    ''XXXXX'' '
        + '   ) unity '
  			+ '  FROM b2btp t '
 				+ ' WHERE prjcode = :prjcode '  ;
  with fmDBConv.qyTp do begin
  	Close;
    SQL.Text := sSql;
    ParamByName('PRJCODE').AsString := sPRJCODE;
    Open;
  end;
  fmDBCONV.pbDown.Max := fmDBCONV.qyTp.RecordCount;
  fmDBConv.qyTp.first;
  while (not fmDBConv.qyTp.eof) do begin
  	{ UNITY가 XXXXX 인 경우는 통합발행의 종속이 아닌 업체들 리스트로
      빌링 발행 업체. 'XXXXX' 가 아닌 업체는 통합발행으 prjcode+'_'+tpcode가 나옴 }
  	if (fmDBConv.qyTp.FieldValues['UNITY'] = 'XXXXX') then begin
      //거래명세서 일련 번호 가져오기.
      UGetOrderNKey(fmDBCONV.qyTmp,sAPP_DATE,sPRJCODE,nKey);

      //거래명세서 내역 추가하기
      uOrderList(sAPP_DATE, nKey);


      //기본요금이 없는 업체는 기본요금 내역을 생성하지 않는다..
      if (fmDBConv.qyTp.FieldByName('DEF_AMOUNT').AsFloat > 0) then begin
        //거래명세서 기본요금 추가하기
        uOrderDefAmount(sAPP_DATE, nKey);
      end;

      //유지보수금액이 없는 업체는 유지보수금액을 생성하지 않는다..
      if (fmDBConv.qyTp.FieldByName('AS_AMOUNT').AsFloat > 0) then begin
        //거래명세서 유지보수금액 추가하기
        uOrderSupportAmount(sAPP_DATE, nKey);
      end;

			//요금정책이 4인경우는 약정 요금만 책정함 송수신내역 적용 안함.
      if (fmDBConv.qyTp.FieldValues['AMOUNT_KIND'] = '4') then begin
        //거래명세서 약정금액 추가하기
        uOrderSpecialAmount(sAPP_DATE, nKey);
      end else begin     
        //거래명세서송수신 내역 추가하기
        uOrderDetailAmount(sAPP_DATE, nKey);
      end;

      //거래명세서 합계 및 상세내역 없는 항목 정리하기
      uOrderTotalAmount(sAPP_DATE, nKey);
    end;
    fmDBConv.qyTp.next;
    fmDBCONV.pbDown.StepBy(1);
    Application.ProcessMessages;
  end; //while not fmDBConv.qyTp.Eof do begin
end;

//통합발행을 위한 프로젝트가 있으면 하위 프로젝트 데이타도 있는지 확인.
function checkUnity(sPRJCODE,sAPP_DATE:String):String;
var sSql,sResult : String;
begin
	sResult :='';
  {
   XXXXX는 통합발행을 위해서는 데이타 컨버젼을 해야 하는데 컨버젼 데이타가 없는 경우만 메세지 뿌리기 위해서
  }
  sSQL := 'SELECT p.prjname '
        + '  FROM (SELECT NVL ((SELECT prjcode '
        + '                       FROM b2bdet_doclist '
        + '                      WHERE app_date = :app_date '
        + '                        AND prjcode = u.dst_prjcode '
        + '                        AND ROWNUM = 1), '
        + '                    ''XXXXX'' '
        + '                   ) gotdata, '
        + '               dst_prjcode '
        + '          FROM (SELECT DISTINCT prjcode, dst_prjcode '
        + '                           FROM b2btp_unity '
        + '                          WHERE prjcode = :prjcode) u) u, '
        + '		b2bprj p '
        + ' WHERE gotdata = ''XXXXX'' '
        + '   and p.prjcode=u.dst_prjcode ';

  with fmDBConv.qyTmp do begin
  	Close;
    SQL.Text := sSql;
    ParamByName('app_date').AsString:= sAPP_DATE;
    ParamByName('PRJCODE').AsString:= sPRJCODE;
    Open;
    while not eof do begin
    	sResult := sResult + FieldValues['PRJNAME']+',';
      next;
    end;
  end;
  Result := sResult;
end;

//기존 변환 정보가 있는지 확인..
function checkAmount(sPRJCODE, sAPP_DATE:String):Boolean;
var sSql : String;
begin
  sSQL := 'SELECT ''X'' FROM DUAL '
        + ' WHERE EXISTS (SELECT APP_DATE FROM B2BORDER_LIST '
        + '                WHERE APP_DATE=:APP_DATE AND CONVERTDATA=:CONVERTDATA '
        + '                  AND TP_PRJCODE =:PRJCODE)';
  with fmDBConv.qyTmp do begin
  	Close;
    SQL.Text := sSql;
    ParamByName('APP_DATE').AsString := sAPP_DATE;
    ParamByName('CONVERTDATA').AsString := '1';
    ParamByName('PRJCODE').AsString:= sPRJCODE;
    Open;
    Result := RecordCount > 0;
  end;
end;

//거래명세서의 내역 추가하기.
procedure uOrderList(sAPP_DATE:String;nKey:Array of Integer);
var sSql : String;
begin
  sSql := 'INSERT INTO  B2BORDER_LIST '
         +'(APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, ORDERDATE, TP_PRJCODE, TP_TPCODE, TP_NAME,'
         +' B2B_PRJCODE, B2B_TPCODE,  USERID,CONVERTDATA)'
         +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :ORDERDATE,:TP_PRJCODE,:TP_TPCODE, :TP_NAME,'
         +' :B2B_PRJCODE, :B2B_TPCODE,:USERID,''1'')';
  with fmDBConv.qyTmp do begin
  	Close;
    SQL.Text := sSql;
    ParamByName('APP_DATE').AsString := sAPP_DATE;
    ParamByName('SERIALNO1').AsInteger := nKey[0];
    ParamByName('SERIALNO2').AsInteger := nKey[1];
    ParamByName('MAKEDATE').AsString := FormatDateTime('yyyy-mm-dd',fmDBConv.dtmMake.Date);
    ParamByName('ORDERDATE').AsString := FormatDateTime('yyyy-mm-dd',fmDBConv.dtmOrder.Date);
    ParamByName('TP_PRJCODE').AsString := fmDBConv.qyTp.FieldByName('PRJCODE').AsString;
    ParamByName('TP_TPCODE').AsString := fmDBConv.qyTp.FieldByName('TPCODE').AsString;
    ParamByName('TP_NAME').AsString := fmDBConv.qyTp.FieldByName('TPNAME').AsString;
    ParamByName('B2B_PRJCODE').AsString := fmMain.sPrjCode;
    ParamByName('B2B_TPCODE').AsString := fmMain.sTpCode;
    ParamByName('USERID').AsString := fmMain.sUserID;
    ExecSQL;
  end;
end;

//거래명세서 금액 합계 및 상세내역 없는 항목 정리하기.
procedure uOrderTotalAmount(sAPP_DATE:String; nKey:Array of Integer);
var sSql:String;
begin
    //합계내야지.
    sSql := 'SELECT SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
          + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BORDER_DET '
          + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
    UOpenSql(fmDBConv.qyTmp,sSql,[sAPP_DATE,nKey[0],nKey[1]]);
    //디테일 금액이 없는 항목은 삭제..
    if (fmDBConv.qyTmp.FieldByName('TAX_AMOUNT').AsFloat > 0) then begin
      sSql := 'UPDATE B2BORDER_LIST '
            + ' SET ITEM_CNT =:P1, SUP_AMOUNT=:P2, VAT_AMOUNT =:P3, TAX_AMOUNT=:P4, TOTAL_AMOUNT=:P5'
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UExecSql(fmDBConv.qyTmp,sSql,[ fmDBConv.qyTmp.FieldByName('ITEM_CNT').AsFloat,fmDBConv.qyTmp.FieldByName('SUP_AMOUNT').AsFloat,
                              fmDBConv.qyTmp.FieldByName('VAT_AMOUNT').AsFloat,fmDBConv.qyTmp.FieldByName('TAX_AMOUNT').AsFloat,
                              fmDBConv.qyTmp.FieldByName('TAX_AMOUNT').AsFloat, sAPP_DATE,nKey[0],nKey[1]]);
      //세금 계산서 넘기자.
      sSql := 'SELECT * FROM B2BORDER_LIST '
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UOpenSql(fmDBConv.qyOrder,sSql,[sAPP_DATE,nKey[0],nKey[1]]);
      UTaxConv(sAPP_DATE,fmDBConv.qyOrder);
    end else begin
      sSql := 'DELETE FROM B2BORDER_LIST '
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UExecSql(fmDBConv.qyTmp,sSql,[ sAPP_DATE,nKey[0],nKey[1]]);
    end;

end;

//거래명세서의 기본 요금 추가하기.
procedure uOrderDefAmount(sAPP_DATE:String;nKey:Array of Integer);
var
    vData : Array of Variant;
begin
  setLength(vData,9);
    vData[00] := sAPP_DATE;//적용년월
    vData[01] := nKey[0]; //거래명세서 책
    vData[02] := nKey[1]; //거래명세서 권
    vData[03] := '5'; //1:건별, 2:KByte별, 3:기타, 4:약정료, 5:기본요금, 6:유지보수료
    if (fmDBConv.qyTp.FieldByName('PRJCODE').AsString ='0005') then
      vData[04] := '서비스 이용료'
    else
      vData[04] := 'MailBox 기본료';
    vData[05] := '';//규격
    vData[06] := 0;//수량
    vData[07] := fmDBConv.qyTp.FieldByName('DEF_AMOUNT').AsFloat;//단가
    vData[08] := fmDBConv.qyTp.FieldByName('DEF_AMOUNT').AsFloat;//공급금액
    uOrderDetailAmountInsert(vData);
end;

//거래명세서의 유지보수금액 추가하기.
procedure uOrderSupportAmount(sAPP_DATE:String;nKey:Array of Integer);
var
    vData : Array of Variant;
begin
	setLength(vData,9);
    vData[00] := sAPP_DATE;//적용년월
    vData[01] := nKey[0]; //거래명세서 책
    vData[02] := nKey[1]; //거래명세서 권
    vData[03] := '6'; //1:건별, 2:KByte별, 3:기타  4:약정료, 5:기본요금, 6:유지보수료
    vData[04] := '유지보수금';
    vData[05] := '';//규격
    vData[06] := 0;//수량
    vData[07] := fmDBConv.qyTp.FieldByName('AS_AMOUNT').AsFloat;//단가
    vData[08] := fmDBConv.qyTp.FieldByName('AS_AMOUNT').AsFloat;//공급금액
    uOrderDetailAmountInsert(vData);
end;

//거래명세서의 약정금액 추가하기.
procedure uOrderSpecialAmount(sAPP_DATE:String;nKey:Array of Integer);
var
    vData : Array of Variant;
begin
	setLength(vData,9);
    vData[00] := sAPP_DATE;//적용년월
    vData[01] := nKey[0]; //거래명세서 책
    vData[02] := nKey[1]; //거래명세서 권
    vData[03] := '4'; //1:건별, 2:KByte별, 3:기타  ,4:약정료, 5:기본요금, 6:유지보수료
    vData[04] := '특정 약정료';
    vData[05] := '';//규격
    vData[06] := 0;//수량
    vData[07] := fmDBConv.qyTp.FieldByName('SP_AMOUNT').AsFloat;//단가
    vData[08] := fmDBConv.qyTp.FieldByName('SP_AMOUNT').AsFloat;//공급금액
    uOrderDetailAmountInsert(vData);
end;

//거래명세서의 유지보수금액 추가하기.
procedure uOrderDetailAmountInsert(vData:Variant);
var sSql : String;
   nSerialNo : Integer;
   nVat : Extended;
begin
  sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO,'
         +' DIVI, ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT)'
         +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :SERIALNO, '
         +' :DIVI, :ITEMNAME, :ITEMSIZE, :ITEM_CNT, :BASIC_AMOUNT, :SUP_AMOUNT, :VAT_AMOUNT, :TAX_AMOUNT)';
    //상세내역 차수 생성..
  nSerialNo := UGetOrdDetNKey(fmDBConv.qyTmp,vData[00],[vData[01],vData[02]]);
  with fmDBConv.qyTmp do begin
    Close;
    SQL.Text := sSql;
    ParamByName('APP_DATE').AsString := vData[00];
    ParamByName('SERIALNO1').AsInteger := vData[01];
    ParamByName('SERIALNO2').AsInteger := vData[02];
    ParamByName('SERIALNO').AsInteger := nSerialNo;
    ParamByName('DIVI').AsString := vData[03];//1:건별, 2:KByte별, 3:기타   ,4:약정료, 5:기본요금, 6:유지보수료
    //
    ParamByName('ITEMNAME').AsString := vData[04];

    ParamByName('ITEMSIZE').AsString := vData[05];//규격
    ParamByName('ITEM_CNT').AsFloat := vData[06];//수량
    ParamByName('BASIC_AMOUNT').AsFloat := vData[07];//단가
    ParamByName('SUP_AMOUNT').AsFloat := vData[08];//공급금액
    nVat := (vData[08] * 0.1) div 1;
    ParamByName('VAT_AMOUNT').AsFloat := nVat;//부가세
    ParamByName('TAX_AMOUNT').AsFloat := vData[08]+nVat;//세액합계
    ExecSQL;
  end;
end;



procedure uOrderDetailAmount(sAPP_DATE: String; nKey : Array of Integer);
var sSQL : String;
	nQty, nSumQty : Extended;
  vData : Array of Variant;
begin
  setLength(vData,9);
  with fmDBCONV.qyTmp do begin
  	Close;
    //b2btp_unity가 없는 경우가 있고, 있을때는 양쪽 테이블에 같이 등록되는 경우가 있어 union에 all을 제외함.
    sSql :='SELECT decode(:GUBN,''1'',sum(edicount),sum(edisize)) nQTY '
  				+'  FROM B2BDET_DOCLIST '
 					+' WHERE APP_DATE = :APP_DATE '
   				+'	 AND (GIRONO) in '
          +'					(SELECT GIRONO FROM b2btp '
					+'						WHERE prjcode=:prjcode AND tpcode=:tpcode '
          +'           UNION /* b2btp_unity가 없는 경우가 있고, 있을때는 양쪽 테이블에 같이 등록되는 경우가 있어 union에 all을 제외함.*/ '
					+'					 SELECT girono FROM b2btp_unity '
					+'						WHERE prjcode=:prjcode AND tpcode=:tpcode) '	;
    SQL.Text := sSQL;
    ParamByName('PRJCODE').AsString := fmDBConv.qyTp.FieldByName('PRJCODE').AsString;
    ParamByName('APP_DATE').AsString := sAPP_DATE;
    ParamByName('TPCODE').AsString := fmDBConv.qyTp.FieldByName('TPCODE').AsString;
    ParamByName('GUBN').AsString := fmDBConv.qyTp.FieldByName('AMOUNT_KIND').AsString;
    Open;
    if (RecordCount = 0) then Begin
    	//자료가 없으니 상세내역 추가 필요 없겠지..
    	Exit;
    end;
    nQty := FieldByName('NQTY').AsFloat;
  end;

  sSql := 'SELECT * FROM B2BTP_AMOUNT'
        + ' WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ORDER BY NQTY';
  UOpenSql(fmDBCONV.qyAmount,sSql,[fmDBConv.qyTp.FieldByName('PRJCODE').AsString,fmDBConv.qyTp.FieldByName('TPCODE').AsString]);

  fmDBCONV.qyAmount.first;
  nSumQty :=0;
  vData[00] := sAPP_DATE;//적용년월
  vData[01] := nKey[0]; //거래명세서 책
  vData[02] := nKey[1]; //거래명세서 권

  while (not fmDBCONV.qyAmount.eof) and (nQty > 0) do begin
    vData[03] := fmDBCONV.qyTp.FieldByName('AMOUNT_KIND').AsString; //1:건별, 2:KByte별, 3:기타
    vData[04] := '송수신 사용료';
    vData[05] := '';//규격
    //   5000(등급별 사용량)                1000 (사용량)
    if (fmDBCONV.qyAmount.FieldByName('NQTY').AsFloat >= (nQty+nSumQty)) then begin
      vData[06] := nQty;         //수량
      vData[07] := fmDBCONV.qyAmount.FieldByName('APP_AMOUNT').AsFloat;   //단가
      nQty := 0;
    end else begin
      vData[06] := fmDBCONV.qyAmount.FieldByName('NQTY').AsFloat; //수량
      vData[07] := fmDBCONV.qyAmount.FieldByName('APP_AMOUNT').AsFloat; //단가
      nQty := nQty - fmDBCONV.qyAmount.FieldByName('NQTY').AsFloat;
      nSumQty := nSumQty + vData[06];//계산한거는 빼야지..
    end;

    if ( fmDBCONV.qyTp.FieldByName('AMOUNT_KIND').AsString='2') then begin
      vData[05] := 'Byte';//단위
      vData[08] := (vData[06] div 1024) * vData[07];//공급금액
    end else begin
      vData[05] := 'EA';//단위
      vData[08] := (vData[06]  * vData[07]) div 1;//공급금액
    end;
    //테이블에 넣기.
  	uOrderDetailAmountInsert(vData);

    fmDBConv.qyAmount.Next;
  end;//while (not qyTmp.eof) and (nQty > 0) do begin
end;

//세금계산서 발행.
procedure UTaxConv(sAPP_DATE:String;qyOrder:TQuery);
Var sSql : String;
   nKey : Array [0..1] of integer;
   vData : Array of Variant;
   sprjname  :String;
begin
    SetLength(vData,24);

    //이미 작성된 세금계산서가 있는지 확인한다.
    sSql := 'SELECT APP_DATE FROM B2BTAX_LIST WHERE APP_DATE=:APPDATE AND OKEY1=:OKEY1 AND OKEY2=:OKEY2'
          + ' AND TP_PRJCODE = :PRJCODE';
    UOpenSQL(fmDBConv.qyTmp,sSQl,[sAPP_DATE, fmDBConv.qyOrder.FieldByName('SerialNo1').AsInteger, fmDBConv.qyOrder.FieldByName('SerialNo2').AsString,
    				fmDBConv.qyOrder.FieldByName('TP_PRJCODE').AsString]);
    if (fmDBConv.qyTmp.RecordCount > 0 ) then begin
      MessageDlg('세금계산서가 발행된 거래명세서입니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    //프로젝트명을 가져온다. 계산서 리스트이 비고에 프로젝트 명을 넣어줄것을 요청
    sSql := 'SELECT PRJNAME FROM B2BPRJ WHERE PRJCODE = :PRJCODE';
    UOpenSQL(fmDBConv.qyTmp,sSQl,[fmDBConv.qyOrder.FieldByName('TP_PRJCODE').AsString]);
    sPRJNAME := fmDBConv.qyTmp.fieldbyname('PRJNAME').AsString;
    //일련번호를 가져온다.
    if Not UGetTaxNKey(fmDBConv.qyTmp,sAPP_DATE, fmDBConv.qyOrder.FieldByName('TP_PRJCODE').AsString,nKey) then begin
      MessageDlg('프로젝트코드에서 일련번호를 가져오지 못했습니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    //마스터를 Insert한다.
    sSql := 'INSERT INTO B2BTAX_LIST '
           +' (APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, B2B_PRJCODE,B2B_TPCODE, TP_PRJCODE,'
           +'  TP_TPCODE, TP_REG_NO, TP_NAME,TP_BOSSNAME, TP_ADDRESS, TP_UPTAE,TP_JONGMOK, ITEM_CNT,'
           +'  SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, TOTAL_AMOUNT, TAX_DIVI, USERID,OKEY1,OKEY2,CONVERTDATA, BIGO)'
           +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :B2B_PRJCODE,:B2B_TPCODE,:TP_PRJCODE,'
           +' :TP_TPCODE, :TP_REG_NO, :TP_NAME, :TP_BOSSNAME, :TP_ADDRESS,:TP_UPTAE, :TP_JONGMOK, :ITEM_CNT,'
           +' :SUP_AMOUNT, :VAT_AMOUNT, :TAX_AMOUNT,:TOTAL_AMOUNT,:TAX_DIVI, :USERID, :OKEY1, :OKEY2,''1'', :BIGO)';
    vData[0] := sAPP_DATE;
    vData[1] := nKey[0];
    vData[2] := nKey[1];
    vData[3] := fmDBConv.qyOrder.FieldValues['MAKEDATE'];
    vData[4] := fmDBConv.qyOrder.FieldByName('B2B_PRJCODE').AsString;
    vData[5] := fmDBConv.qyOrder.FieldByName('B2B_TPCODE').AsString;
    vData[6] := fmDBConv.qyOrder.FieldByName('TP_PRJCODE').Asstring;
    vData[7] := fmDBConv.qyOrder.FieldByName('TP_TPCODE').AsString;
    vData[8] := fmDBConv.qyTp.FieldByName('REG_NO').AsString;
    vData[9] := fmDBConv.qyTp.FieldByName('TPNAME').AsString;
    vData[10] := fmDBConv.qyTp.FieldByName('BOSS_NAME').AsString;
    vData[11] := fmDBConv.qyTp.FieldByName('ADDRESS').AsString;
    vData[12] := fmDBConv.qyTp.FieldByName('UPTAE').AsString;
    vData[13] := fmDBConv.qyTp.FieldByName('JONGMOK').AsString;
    vData[14] := fmDBConv.qyOrder.FieldByName('ITEM_CNT').AsFloat;
    vData[15] := fmDBConv.qyOrder.FieldByName('SUP_AMOUNT').AsFloat;
    vData[16] := fmDBConv.qyOrder.FieldByName('VAT_AMOUNT').AsFloat;
    vData[17] := fmDBConv.qyOrder.FieldByName('TAX_AMOUNT').AsFloat;
    vData[18] := fmDBConv.qyOrder.FieldByName('TAX_AMOUNT').AsFloat;//세금계산서에는 연체금액을 포함하지 않는다.
    vData[19] := '20';//영수/청구 여부는 기본 '20:청구'로 한다.
    vData[20] := fmMain.sUserID;
    vData[21] := fmDBConv.qyOrder.FieldByName('SERIALNO1').AsInteger;
    vData[22] := fmDBConv.qyOrder.FieldByName('SERIALNO2').AsInteger;
    vData[23] := sPRJNAME;

    UExecSQL(fmDBConv.qyTmp,sSql,vData);
    //디테일을 Insert한다.(송수신요금 제외)      D.DIVI 1:건별, 2:KByte별, 3:기타   ,4:약정료, 5:기본요금, 6:유지보수료
    sSQL := ' INSERT INTO B2BTAX_DET SELECT D.APP_DATE, :SERIALNO11, :SERIALNO21, ROWNUM SERIALNO, '
          + ' (SELECT L.MAKEDATE FROM B2BORDER_LIST L'
          + '   WHERE L.APP_DATE=D.APP_DATE AND L.SERIALNO1=D.SERIALNO1 AND L.SERIALNO2=D.SERIALNO2) MAKEDATE,'
          + ' D.ITEMNAME, D.ITEMSIZE, D.ITEM_CNT, D.BASIC_AMOUNT, D.SUP_AMOUNT, D.VAT_AMOUNT, D.TAX_AMOUNT, '''' BIGO '
          + ' FROM B2BORDER_DET D WHERE D.APP_DATE=:APP_DATE AND D.SERIALNO1=:SERIALNO1 '
          + '                           AND D.SERIALNO2=:SERIALNO2 AND D.DIVI>=''3''';
    UExecSQL(fmDBConv.qyTmp,sSql,[vData[1],vData[2],vData[0],vData[21],vData[22]]);
    //송수신요금 합계,
    sSQL := ' SELECT  DIVI, COUNT(DIVI) DIVI_CNT, SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT)/SUM(ITEM_CNT) BASIC_AMOUNT, '
          + ' SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT, SUM(TAX_AMOUNT) TAX_AMOUNT '
          + ' FROM B2BORDER_DET  '
          + ' WHERE APP_DATE=:APPDATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND DIVI < ''3'''
          + ' GROUP BY DIVI'         ;
    UOpenSQL(fmDBConv.qyTmp,sSql,[vData[0],vData[21],vData[22]]);
    fmDBConv.qyTmp.First;
    while (not fmDBConv.qyTmp.Eof) do begin
      if (fmDBConv.qyTmp.FieldByName('DIVI').AsString <> '') then begin
        //일련번호를 가져온다.
        vData[3] := UGetTaxDetNKey(fmDBConv.qyTmp1,vData[0],[vData[1],vData[2]]);
        vData[4] := fmDBConv.qyOrder.FieldValues['MAKEDATE'];
        vData[5] := '송수신 이용료';
          if (fmDBConv.qyTmp.FieldByName('DIVI').AsString='1') then
            vData[6] := 'EA'
          else
            vData[6] := 'Byte';

        vData[7] := fmDBConv.qyTmp.FieldByName('ITEM_CNT').AsInteger;
        //요율 단계를 2개 이상 거친거는 단가의 의미가 없다.
        if (fmDBConv.qyTmp.FieldByName('DIVI_CNT').AsInteger > 1) then begin
          vData[8] := 0;
        end else begin
          vData[8] := fmDBConv.qyTmp.FieldByName('BASIC_AMOUNT').AsFloat;
        end;
        vData[9] := fmDBConv.qyTmp.FieldByName('SUP_AMOUNT').AsFloat;
        vData[10] := fmDBConv.qyTmp.FieldByName('VAT_AMOUNT').AsFloat;
        vData[11] := fmDBConv.qyTmp.FieldByName('TAX_AMOUNT').AsFloat;
        vData[12] := '';//비고
        sSQL := ' INSERT INTO B2BTAX_DET ( APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, MAKEDATE, ITEMNAME, ITEMSIZE, '
              + ' ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, BIGO )'
              + ' VALUES( :P0, :P1, :P2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11, :P12)';
        UExecSQL(fmDBConv.qyTmp1,sSql,[vData[0],vData[1],vData[2],vData[3], vData[4], vData[5], vData[6],
                 vData[7],vData[8], vData[9], vData[10], vData[11],vData[12]]);
      end;
      fmDBConv.qyTmp.Next;
    end;
end;
end.
