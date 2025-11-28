unit Conv;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List, ImgList, ActnList, DB, StdCtrls, ComCtrls, ToolWin,
  ExtCtrls, Grids, DBGrids, DBTables,Registry, DBCtrls, Menus;

type
  TfmConv = class(TfmList)
    opB2b: TOpenDialog;
    qyBil: TQuery;
    myDb: TDatabase;
    Panel2: TPanel;
    lbField: TListBox;
    lbTable: TListBox;
    qyTmp: TQuery;
    DataSource1: TDataSource;
    qyTp: TQuery;
    qyBilTp: TQuery;
    qyOrder: TQuery;
    PopConv: TPopupMenu;
    ppTP: TMenuItem;
    ppAmount: TMenuItem;
    procedure lbTableDblClick(Sender: TObject);
    procedure acSearchExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ppTPClick(Sender: TObject);
    procedure ppAmountClick(Sender: TObject);
  private
    { Private declarations }
    //ODBC설정
    function URegODBC:Boolean;
    //거래처 컨버젼.
    Procedure UTpConv(sPRJCODE,sKIND : String);
    //거래명세서 컨버젼..
    procedure UAMOUNTConv(sPRJCODE, sAPP_DATE:String);
    //세금계산서
    procedure UTaxConv(qyOrder:TQuery);
  public
    { Public declarations }
  end;

var
  fmConv: TfmConv;

implementation
uses BilingUtil, MAIN;
{$R *.dfm}

procedure TfmConv.lbTableDblClick(Sender: TObject);
var sSql : String;
begin
  sSql := 'SELECT * FROM ';
  sSql := sSql + lbTable.Items.Strings[lbTable.ItemIndex];
  qyBil.Close;
  qyBil.SQL.Text := sSql;
  qyBil.Open;
  qyBil.GetFieldNames(lbField.Items);

end;

procedure TfmConv.acSearchExecute(Sender: TObject);
begin
  ppAmountClick(Sender);
end;
//송수신사용료 컨버젼..
procedure TfmConv.UAMOUNTConv(sPRJCODE, sAPP_DATE:String);
var sSql: String;
   vData,vDet :Array of Variant;
   nKey : Array [0..1] of Integer;
   nQty,nSumQty: Extended;
begin
  SetLength(vData,11);
  SetLength(vDet,12);

  qyBilTp.Close;
  qyBilTp.Open;
  qyBilTp.First;
  While (Not qyBilTp.Eof) do begin
    if (qyBilTp.FieldByName('고객번호').AsString >'') then begin
      sSql := 'SELECT * FROM B2BTP WHERE GIRONO=:GIRONO ORDER BY GIRONO';
      UOpenSQL(qyTp, sSql, [qyBilTp.FieldValues['고객번호']]);
      if (qyTp.RecordCount > 0 ) then begin  //거래처가 없으면 하지 말아야지..
        UGetOrderNKey(qyTmp,sAPP_DATE,sPRJCODE,nKey);
        //거래내역 추가
        vData[00] := sAPP_DATE;
        vData[01] := nKey[0];
        vData[02] := nKey[1];
        vData[03] := FormatDateTime('yyyy-mm-dd',Now);
        vData[04] := FormatDateTime('yyyy-mm-dd',Now);
        vData[05] := sPrjCode;
        vData[06] := qyTp.FieldValues['TPCODE'];
        vData[07] := qyTp.FieldValues['TPNAME'];
        vData[08] := fmMain.sPrjCode;
        vData[09] := fmMain.sTpCode;
        vData[10] := fmMain.sUserID;
        sSql := 'INSERT INTO  B2BORDER_LIST '
               +'(APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, ORDERDATE, TP_PRJCODE, TP_TPCODE, TP_NAME,'
               +' B2B_PRJCODE, B2B_TPCODE,  USERID)'
               +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :ORDERDATE,:TP_PRJCODE,:TP_TPCODE, :TP_NAME,'
               +' :B2B_PRJCODE, :B2B_TPCODE,:USERID)';
        UExecSQL(qyTmp, sSql, vData);
        vDet[00] := sAPP_DATE;
        vDet[01] := nKey[0];
        vDet[02] := nKey[1];
        //거래 상세 내역 추가..
        //기본 요금이 있으면 기본 요금 추가.
        if (qyTp.FieldByName('DEF_AMOUNT').AsFloat > 0) then begin
          //일련번호 가져오기
          vDet[03] := UGetOrdDetNKey(qyTmp,sAPP_DATE,[vDet[01],vDet[02]]);
          vDet[04] := '3';//1:건별, 2:KByte별, 3:기타
          vDet[05] := 'MailBox 기본료';
          vDet[06] := 'EA';
          nQty := 1;
          vDet[07] := nQty;
          vDet[08] := qyTp.FieldValues['DEF_AMOUNT'];
          vDet[09] := qyTp.FieldValues['DEF_AMOUNT'];//공급금액
          vDet[10] := (qyTp.FieldValues['DEF_AMOUNT'] * 0.1) div 1;//부가세
          vDet[11] := vDet[09]+vDet[10];
          sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO,'
                 +' DIVI, ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT )'
                 +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11)';
          UExecSQL(qyTmp, sSql, vDet);
        end;
        //유지보수금이 있으면 유지 보수 추가
        if (qyTp.FieldByName('AS_AMOUNT').AsFloat > 0) then begin
          //일련번호 가져오기
          vDet[03] := UGetOrdDetNKey(qyTmp,sAPP_DATE,[vDet[01],vDet[02]]);
          vDet[04] := '3';//1:건별, 2:KByte별, 3:기타
          vDet[05] := '유지보수금';
          vDet[06] := '';
          nQty := 1;
          vDet[07] := nQty;
          vDet[08] := qyTp.FieldValues['AS_AMOUNT'];
          vDet[09] := qyTp.FieldValues['AS_AMOUNT'];//공급금액
          vDet[10] := (qyTp.FieldValues['AS_AMOUNT'] * 0.1) div 1;//부가세
          vDet[11] := vDet[09]+vDet[10];
          sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO,'
                 +' DIVI, ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT )'
                 +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11)';
          UExecSQL(qyTmp, sSql, vDet);
        end;

        //송수신요금 추가.
        if (qyTp.FieldValues['AMOUNT_KIND']='2') then begin
          sSql := 'SELECT ID, COUNT(X.송수신) AS NQTY FROM'
                 +' ( SELECT ID, SUM(문서크기) AS 송수신 FROM 송신 GROUP BY ID'
                 +'   UNION ALL'
                 +'   SELECT ID, SUM(문서크기) AS 송수신 FROM 수신 GROUP BY ID ) X'
                 +' WHERE ID=:ID GROUP BY ID ORDER BY ID';
        end else begin
          sSql := 'SELECT ID, COUNT(X.송수신) AS NQTY FROM'
                 +' ( SELECT ID, COUNT(송수신구분) AS 송수신 FROM 송신 GROUP BY ID'
                 +'   UNION ALL'
                 +'   SELECT ID, COUNT(송수신구분) AS 송수신 FROM 수신 GROUP BY ID ) X'
                 +' WHERE ID=:ID GROUP BY ID ORDER BY ID';
        end;
        UOpenSQL(qyBil,sSql,[qyBilTp.FieldValues['고객번호']]);
        if ( qyBil.RecordCount > 0) and (qyBil.FieldValues['ID']<>null) then begin
          nQty := qyBil.FieldByName('NQTY').AsFloat;
          sSql := 'SELECT * FROM B2BTP_AMOUNT'
                + ' WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ORDER BY NQTY';
          UOpenSql(qyTmp,sSql,[sPRJCODE,qyTp.FieldValues['TPCODE']]);
          qyTmp.first;
          nSumQty :=0;
          while (not qyTmp.eof) and (nQty > 0) do begin
            //일련번호 가져오기
            vDet[03] := UGetOrdDetNKey(qyTmp,sAPP_DATE,[vDet[01],vDet[02]]);
            vDet[04] := qyTp.FieldValues['AMOUNT_KIND'];//1:건별, 2:KByte별, 3:기타
            vDet[05] := '송수신 사용료';
                   //   5000                           1000
            if (qyTmp.FieldByName('NQTY').AsFloat >= (nQty+nSumQty)) then begin
              vDet[07] := nQty;
              vDet[08] := qyTmp.FieldValues['APP_AMOUNT'];
              nQty := 0;
            end else begin
              vDet[07] := qyTmp.FieldValues['NQTY'];
              vDet[08] := qyTmp.FieldValues['APP_AMOUNT'];
              nQty := nQty - qyTmp.FieldValues['NQTY'];
              nSumQty := nSumQty + vDet[07];//계산한거는 빼야지..
            end;
            if ( qyTp.FieldValues['AMOUNT_KIND']='2') then begin
              vDet[06] := 'KB';//단위
              vDet[09] := (qyTmp.FieldValues['NQTY'] div 1024) * vDet[08];//공급금액
            end else begin
              vDet[06] := 'EA';//단위
              vDet[09] := qyTmp.FieldValues['NQTY']  * vDet[08];//공급금액
            end;
            vDet[10] := vDet[09] * 0.1;//부가세
            vDet[11] := vDet[09]+vDet[10];
            sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, '
                   +' IVI, ITEMNAME, TIEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT'
                   +' VALUES (:P0, :P1, :P2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11)';
            UExecSQL(qyTmp, sSql, vDet);
            qyTmp.Next;
          end;//while (not qyTmp.eof) and (nQty > 0) do begin
        end;  //if ( qyBil.RecordCount > 0) then begin  //송수신 합계..
        //합계내야지.
        sSql := 'SELECT SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
              + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BORDER_DET '
              + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
        UOpenSql(qyTmp,sSql,[sAPP_DATE,vData[1],vData[2]]);
        sSql := 'UPDATE B2BORDER_LIST '
              + ' SET ITEM_CNT =:P1, SUP_AMOUNT=:P2, VAT_AMOUNT =:P3, TAX_AMOUNT=:P4, TOTAL_AMOUNT=:P5'
              + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
        UExecSql(qyTmp,sSql,[ qyTmp.FieldValues['ITEM_CNT'],qyTmp.FieldValues['SUP_AMOUNT'],
                                qyTmp.FieldValues['VAT_AMOUNT'],qyTmp.FieldValues['TAX_AMOUNT'],qyTmp.FieldValues['TAX_AMOUNT'],
                                sAPP_DATE,vData[1],vData[2]]);

        //세금 계산서 넘기자.
        sSql := 'SELECT * FROM B2BORDER_LIST '
              + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
        UOpenSql(qyOrder,sSql,[sAPP_DATE,vData[1],vData[2]]);
        UTaxConv(qyOrder);

      end;  //if (qyTp.RecordCount > 0 ) then
    end;//if (qyBilTp.FieldByName('고객번호').AsString >'') then begin
    qyBilTp.Next;
  end;

end;

//거래처 컨버젼.
Procedure TfmConv.UTpConv(sPRJCODE,sKIND : String);
Var sSql,sISql,sTPCODE : String;
   nTPCODE:Integer;
   vTmp :Array of Variant;
begin
  SetLength(vTmp,21);
  sTPCODE :='0000';
  sSql := 'SELECT * FROM 거래처등록코드';
  UOpenSQL(qyBil, sSql,[]);

    qyBil.first;
    While (Not qyBil.Eof) do begin
      if ( Length(qyBil.FieldByName('고객번호').AsString) = 12) then begin
        sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND GIRONO=:GIRONO ORDER BY GIRONO';
        UOpenSQL(qyTp, sSql,[sPRJCODE,qyBil.FieldByName('고객번호').AsString]);
        if (qyTp.RecordCount > 0) then begin
          sISQL := 'UPDATE';
          sTPCode := qyTp.FieldValues['TPCODE'];
        end else begin
          sISQL := 'INSERT';
          sSql := 'SELECT MAX(TPCODE) TPCODE FROM B2BTP WHERE PRJCODE=:PRJCODE ';
          UOpenSQL(qyTmp, sSQl, [sPRJCODE]);
          if (qyTmp.FieldByName('TPCODE').AsString='') then
            nTpCode := 1
          else
            nTpCode := qyTmp.FieldByName('TPCODE').AsInteger+1;
          //
          sTPCode := Copy(sTPCode, 1,5-Length(IntToStr(nTpCode))) + IntToStr(nTpCode);
        end;

        vTmp[00] := sPRJCODE;
        vTmp[01] := sTPCODE;
        vTmp[02] := qyBil.FieldByName('회사명').AsString;
        vTmp[03] := StringReplace(qyBil.FieldByName('사업자번호').AsString,'-','',[rfReplaceAll]);
        vTmp[04] := qyBil.FieldByName('대표자명').AsString;
        vTmp[05] := qyBil.FieldByName('전화번호').AsString;

        vTmp[06] := '';//팩스번호
        vTmp[07] := qyBil.FieldByName('회사주소').AsString;
        vTmp[08] := qyBil.FieldByName('부서').AsString;
        vTmp[09] := qyBil.FieldByName('이용자').AsString;
        vTmp[10] := qyBil.FieldByName('사용ID').AsString;
        vTmp[11] := qyBil.FieldByName('이메일').AsString;
        vTmp[12] := '';//우편번호
        vTmp[13] := qyBil.FieldByName('우편번호').AsString;//청구지우편번호
        vTmp[14] := qyBil.FieldByName('요금청구주소').AsString;
        sSql := 'SELECT  DEF_AMOUNT, AS_AMOUNT FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
        UOpenSQL(qyTmp, sSQl, [sPRJCODE]);
        vTmp[15] := qyTmp.FieldByName('DEF_AMOUNT').AsFLOAT; //기본요금
        vTmp[16] := qyTmp.FieldByName('AS_AMOUNT').AsFLOAT;     //유지보수료
        vTmp[17] := qyBil.FieldByName('고객번호').AsString;
        vTmp[18] := qyBil.FieldByName('업태').AsString;     //유지보수료
        vTmp[19] := qyBil.FieldByName('종목').AsString;
        vTmp[20] := sKIND;
        if (sISQL='INSERT') then begin
          sSql := 'INSERT INTO B2BTP (PRJCODE, TPCODE, TPNAME, REG_NO, BOSS_NAME, TEL_NO, FAX_NO,'
                + ' ADDRESS, USER_PART, USER_NAME, USER_ID, USER_EMAIL, ZIPCODE, RECV_ZIPCODE, RECV_ADDRESS,'
                + ' DEF_AMOUNT, AS_AMOUNT, GIRONO, UPTAE, JONGMOK, AMOUNT_KIND) '
                + ' VALUES (:PRJCODE, :TPCODE, :TPNAME, :REG_NO, :BOSS_NAME, :TEL_NO, :FAX_NO, :ADDRESS,'
                + ' :USER_PART, :USER_NAME, :USER_ID, :USER_EMAIL, :ZIPCODE, :RECV_ZIPCODE, :RECV_ADDRESS,'
                + ' :DEF_AMOUNT, :AS_AMOUNT, :GIRONO, :UPTAE, :JONGMOK, :AMOUNT_KIND)';
          UExecSQL(qyTmp, sSql, vTmp);
          //B2BPRJ_AMOUNT (요금정책) 카피하기
          sSql := 'INSERT INTO B2BTP_AMOUNT  '
                + ' SELECT PRJCODE, :TPCODE TPCODE, SERIALNO, NQTY, APP_AMOUNT FROM B2BPRJ_AMOUNT '
                + ' WHERE PRJCODE =:PRJCODE ';
          UExecSQL(qyTmp, sSql, [vTmp[1],vTmp[0]]);
        end else begin
          sSql := 'UPDATE B2BTP SET'
                + ' PRJCODE=:P0, TPCODE=:P1, TPNAME=:P2, REG_NO=:P3, BOSS_NAME=:P4, TEL_NO=:P5, FAX_NO=:P6,'
                + ' ADDRESS=:P7, USER_PART=:P8, USER_NAME=:P9, USER_ID=:10, USER_EMAIL=:P11, ZIPCODE=:P12,'
                + ' RECV_ZIPCODE=:P13, RECV_ADDRESS=:P14, DEF_AMOUNT=:P15, AS_AMOUNT=:P16, GIRONO=:P17,'
                + ' UPTAE=:P18, JONGMOK=:P19, AMOUNT_KIND=:P20'
                + ' WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ';
          UExecSQL(qyTmp, sSql, [vTmp[0],vTmp[1],vTmp[2],vTmp[3],vTmp[4],vTmp[5],vTmp[6],vTmp[7],vTmp[8],vTmp[9],vTmp[10],
                 vTmp[11],vTmp[12],vTmp[13],vTmp[14],vTmp[15],vTmp[16],vTmp[17],vTmp[18],vTmp[19],vTmp[20],
                  vTmp[0],vTmp[1]]);
        end;
      end;
      qyBil.Next;
    end;
end;

//ODBC설정
function TfmConv.URegODBC:Boolean;
Var Reg:TRegistry;
  ZString,sODBC:String;
begin
  sODBC := 'B2B_Biling';
  qyBil.Close;
  myDb.Close;
  if Not (opB2B.Execute) then begin
    MessageDlg('파일을 선택하지 않아 변환이 중지되었습니다.', mtInformation,[mbOk], 0);
    Result := false;
    Exit;
  end;

  ZString:=opB2b.FileName; //-> 경로명
  Reg := TRegistry.Create;
  Try
    Reg.RootKey := HKEY_CURRENT_USER;
    Reg.DeleteKey('Software\ODBC\ODBC.INI\'+sODBC); //-> 기존동일한 데이타 베이스 삭제
    If  Reg.OpenKey('\Software\ODBC\ODBC.INI\ODBC Data Sources', True) then Begin
        Reg.WriteString(sODBC,'Microsoft Access Driver (*.mdb)'); //-> sODBC 데이타 베이스명
    End;
    If  Reg.OpenKey('\Software\ODBC\ODBC.INI\'+sODBC, True) then begin
        Reg.WriteString ('DBQ',ZString);
        Reg.WriteString ('Description',sODBC);
        Reg.WriteString ('Driver','C:\WINDOWS\SYSTEM\odbcjt32.dll');
        Reg.WriteInteger('DriverId',25);
        Reg.WriteString ('FIL','MS Access;');
        Reg.WriteInteger('SafeTransactions',0);
        Reg.WriteString ('UID','');
        Reg.WriteString ('PWD','');

    End;
    If  Reg.OpenKey('\Software\ODBC\ODBC.INI\'+sODBC+'\Engines\Jet', True) then begin
        Reg.WriteString ('ImplicitCommitSync','');
        Reg.WriteInteger('MaxBufferSize',2048);
        Reg.WriteInteger('PageTimeout',5);
        Reg.WriteInteger('Threads',3);
        Reg.WriteString ('UserCommitSync','Yes');
    End;
    Result := true;
  Finally
    Reg.CloseKey;
    Reg.Free;
//    MessageDlg('ODBC설정을 완료 하였습니다', mtInformation,[mbOk], 0);
  End;
  myDb.Open;
  myDb.GetTableNames(lbTable.Items);

end;

procedure TfmConv.FormCreate(Sender: TObject);
begin
  inherited;
  qyTmp.Close;
  qyTmp.Open;
  cbFind.Clear;
  qyTmp.First;
  while not(qyTmp.Eof) do begin
    cbFind.Items.Add(qyTmp.FieldByName('PRJCODE').AsString+':'+qyTmp.FieldByName('PRJNAME').AsString);
    qyTmp.Next;
  end;
  cbFind.ItemIndex := 0;
end;
procedure TfmConv.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  myDb.Close;
end;

procedure TfmConv.UTaxConv(qyOrder:TQuery);
Var sSql : String;
   nKey : Array [0..1] of integer;
   vData : Array of Variant;
begin
    SetLength(vData,23);
    vData[0] := FormatDateTime('yyyymm',qyOrder.FieldValues['MAKEDATE']);//YYYYMM
    //이미 작성된 세금계산서가 있는지 확인한다.
    sSql := 'SELECT APP_DATE FROM B2BTAX_LIST WHERE APP_DATE=:APPDATE AND OKEY1=:OKEY1 AND OKEY2=:OKEY2';
    UOpenSQL(qyTmp,sSQl,[vData[0], qyOrder.FieldValues['SerialNo1'], qyOrder.FieldValues['SerialNo2']]);
    if (qyTmp.RecordCount > 0 ) then begin
      MessageDlg('세금계산서가 발행된 거래명세서입니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    //일련번호를 가져온다.
    if Not UGetTaxNKey(qyTmp,vData[0], qyOrder.FieldValues['TP_PRJCODE'],nKey) then begin
      MessageDlg('프로젝트코드에서 일련번호를 가져오지 못했습니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    //TP거래처 정보를 가져온다.
    sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ORDER BY PRJCODE, TPCODE';
    UOpenSQL(qyTp,sSql,[qyOrder.FieldValues['TP_PRJCODe'], qyOrder.FieldValues['TP_TPCODe']]);
    //마스터를 Insert한다.
    sSql := 'INSERT INTO B2BTAX_LIST '
           +' (APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, B2B_PRJCODE,B2B_TPCODE, TP_PRJCODE,'
           +'  TP_TPCODE, TP_REG_NO, TP_NAME,TP_BOSSNAME, TP_ADDRESS, TP_UPTAE,TP_JONGMOK, ITEM_CNT,'
           +'  SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, TOTAL_AMOUNT, TAX_DIVI, USERID,OKEY1,OKEY2)'
           +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :B2B_PRJCODE,:B2B_TPCODE,:TP_PRJCODE,'
           +' :TP_TPCODE, :TP_REG_NO, :TP_NAME, :TP_BOSSNAME, :TP_ADDRESS,:TP_UPTAE, :TP_JONGMOK, :ITEM_CNT,'
           +' :SUP_AMOUNT, :VAT_AMOUNT, :TAX_AMOUNT,:TOTAL_AMOUNT,:TAX_DIVI, :USERID, :OKEY1, :OKEY2)';
    vData[1] := nKey[0];
    vData[2] := nKey[1];
    vData[3] := qyOrder.FieldValues['MAKEDATE'];
    vData[4] := qyOrder.FieldValues['B2B_PRJCODE'];
    vData[5] := qyOrder.FieldValues['B2B_TPCODE'];
    vData[6] := qyOrder.FieldValues['TP_PRJCODE'];
    vData[7] := qyOrder.FieldValues['TP_TPCODE'];
    vData[8] := qyTp.FieldValues['REG_NO'];
    vData[9] := qyTp.FieldValues['TPNAME'];
    vData[10] := qyTp.FieldValues['BOSS_NAME'];
    vData[11] := qyTp.FieldValues['ADDRESS'];
    vData[12] := qyTp.FieldValues['UPTAE'];
    vData[13] := qyTp.FieldValues['JONGMOK'];
    vData[14] := qyOrder.FieldValues['ITEM_CNT'];
    vData[15] := qyOrder.FieldValues['SUP_AMOUNT'];
    vData[16] := qyOrder.FieldValues['VAT_AMOUNT'];
    vData[17] := qyOrder.FieldValues['TAX_AMOUNT'];
    vData[18] := qyOrder.FieldValues['TAX_AMOUNT'];//세금계산서에는 연체금액을 포함하지 않는다.
    vData[19] := '20';//영수/청구 여부는 기본 '20:청구'로 한다.
    vData[20] := fmMain.sUserID;
    vData[21] := qyOrder.FieldValues['SERIALNO1'];
    vData[22] := qyOrder.FieldValues['SERIALNO2'];
    UExecSQL(qyTmp,sSql,vData);
    //디테일을 Insert한다.(송수신요금 제외)
    sSQL := ' INSERT INTO B2BTAX_DET SELECT D.APP_DATE, :SERIALNO11, :SERIALNO21, ROWNUM SERIALNO, '
          + ' (SELECT L.MAKEDATE FROM B2BORDER_LIST L'
          + '   WHERE L.APP_DATE=D.APP_DATE AND L.SERIALNO1=D.SERIALNO1 AND L.SERIALNO2=D.SERIALNO2) MAKEDATE,'
          + ' D.ITEMNAME, D.ITEMSIZE, D.ITEM_CNT, D.BASIC_AMOUNT, D.SUP_AMOUNT, D.VAT_AMOUNT, D.TAX_AMOUNT, '''' BIGO '
          + ' FROM B2BORDER_DET D WHERE D.APP_DATE=:APP_DATE AND D.SERIALNO1=:SERIALNO1 AND D.SERIALNO2=:SERIALNO2 AND D.DIVI=''3''';
    UExecSQL(qyTmp,sSql,[vData[1],vData[2],vData[0],vData[21],vData[22]]);
    //일련번호를 가져온다.
    vData[3] := UGetTaxDetNKey(qyTmp,vData[0],[vData[1],vData[2]]);
    //송수신요금 합계,
    sSQL := ' SELECT DIVI, SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT)/SUM(ITEM_CNT) BASIC_AMOUNT, '
          + ' SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT, SUM(TAX_AMOUNT) TAX_AMOUNT '
          + ' FROM B2BORDER_DET D '
          + ' WHERE APP_DATE=:APPDATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND DIVI != ''3'''
          + ' GROUP BY DIVI';
    UOpenSQL(qyTmp,sSql,[vData[0],vData[21],vData[22]]);
    vData[4] := qyOrder.FieldValues['MAKEDATE'];
    vData[5] := '송수신 이용료';
    if (qyTmp.FieldValues['DIVI']<>null) then begin
      if (qyTmp.FieldValues['DIVI']='1')then
        vData[6] := 'U'
      else
        vData[6] := 'KB';
      vData[7] := qyTmp.FieldValues['ITEM_CNT'];
      vData[8] := qyTmp.FieldValues['BASIC_AMOUNT'];
      vData[9] := qyTmp.FieldValues['SUP_AMOUNT'];
      vData[10] := qyTmp.FieldValues['VAT_AMOUNT'];
      vData[11] := qyTmp.FieldValues['TAX_AMOUNT'];
      vData[12] := '';//비고
      sSQL := ' INSERT INTO B2BTAX_DET ( APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, MAKEDATE, ITEMNAME, ITEMSIZE, '
            + ' ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, BIGO )'
            + ' VALUES( :P0, :P1, :P2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11, :P12)';
      UExecSQL(qyTmp,sSql,[vData[0],vData[1],vData[2],vData[3], vData[4], vData[5], vData[6],
               vData[7],vData[8], vData[9], vData[10], vData[11],vData[12]]);
    end;
end;

procedure TfmConv.ppTPClick(Sender: TObject);
var sTmp, sSql : String;
begin
  sTmp := cbFind.Items[cbFind.ItemIndex];
  if (MessageDlg(sTmp+' 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;
  if (not URegODBC) then begin
    //ODBC등록하다 오류나면 멈춰야지.
    Exit;
  end;
  sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
  sSql := 'SELECT  AMOUNT_KIND FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
  UOpenSQL(qyTmp, sSQl, [sTmp]);
  try
    UStartTransaction;
    qyBil.DisableControls;
    UTpConv(sTmp, qyTmp.FieldByName('Amount_Kind').AsString);
//    UAmountConv(sTmp, '200303');
    UCommit;
  except
    URollback;
  end;
  qyBil.EnableControls;
end;

procedure TfmConv.ppAmountClick(Sender: TObject);
var sTmp, sSql : String;
begin
  sTmp := cbFind.Items[cbFind.ItemIndex];
  if (MessageDlg(sTmp+' 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;
  if (not URegODBC) then begin
    //ODBC등록하다 오류나면 멈춰야지.
    Exit;
  end;
  sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
  sSql := 'SELECT  AMOUNT_KIND FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
  UOpenSQL(qyTmp, sSQl, [sTmp]);
  try
    UStartTransaction;
    qyBil.DisableControls;
    UAmountConv(sTmp, '200303');
    UCommit;
  except
    URollback;
  end;
  qyBil.EnableControls;

end;

end.
