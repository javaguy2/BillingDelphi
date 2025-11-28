unit Conv2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, DB, DBTables, ImgList, ActnList, StdCtrls, ComCtrls,
  ToolWin, ExtCtrls,Registry;

type
  TfmConv = class(TForm)
    Panel1: TPanel;
    acList: TActionList;
    acInsert: TAction;
    acPrint: TAction;
    acSearch: TAction;
    acClose: TAction;
    imgBtn2: TImageList;
    opB2b: TOpenDialog;
    qyBil: TQuery;
    myDb: TDatabase;
    qyTmp: TQuery;
    qyTp: TQuery;
    qyOrder: TQuery;
    qyBilTp: TQuery;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    cbFind: TComboBox;
    ToolBar1: TToolBar;
    ToolButton6: TToolButton;
    acOpen: TAction;
    Label1: TLabel;
    Label2: TLabel;
    dtmMake: TDateTimePicker;
    Label3: TLabel;
    dtmOrder: TDateTimePicker;
    edFileName: TEdit;
    Label4: TLabel;
    dtmApp: TDateTimePicker;
    qyAmount: TQuery;
    pbDown: TProgressBar;
    qyTmp1: TQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSearchExecute(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acOpenExecute(Sender: TObject);
  private
    { Private declarations }
   //ODBC설정
    function URegODBC:Boolean;
    //거래처 컨버젼.
    Procedure UTpConv(sPRJCODE,sKIND : String);
    //거래명세서 컨버젼..
    procedure UAMOUNTConv(sPRJCODE, sAPP_DATE:String);
    //세금계산서
    procedure UTaxConv(sAPP_DATE:String;qyOrder:TQuery);
  public
    { Public declarations }
  end;

var
  fmConv: TfmConv;

implementation

uses MAIN,BillingUtil;

{$R *.dfm}
//송수신사용료 컨버젼..
procedure TfmConv.UAMOUNTConv(sPRJCODE, sAPP_DATE:String);
var sSql,sGiroNo: String;
   vData,vDet :Array of Variant;
   nKey : Array [0..1] of Integer;
   nQty,nSumQty: Extended;
begin
  SetLength(vData,11);
  SetLength(vDet,12);
  sSQL := 'SELECT APP_DATE FROM B2BORDER_LIST WHERE APP_DATE=:APP_DATE AND CONVERTDATA=:CONVERTDATA'
        + ' AND TP_PRJCODE =:PRJCODE';
  UOpenSQL(qyTmp, sSql, [sAPP_DATE, '1',sPRJCODE]);
  if (qyTmp.RecordCount > 0) then begin
    MessageDlg(sAPP_DATE+'월 자료가 이미 존재합니다.'+#13+'기존 자료를 삭제하고 다시 진행하세요', mtInformation,[mbOk], 0);
    Exit;
  end;


  qyBilTp.Close;
  qyBilTp.Open;
  qyBilTp.First;
  pbDown.Min := 0;
  pbDown.Max := qyBilTp.RecordCount;
  pbDown.Position := 0;
  Application.ProcessMessages;
  While (Not qyBilTp.Eof) do begin
    sGiroNo := TRIM(qyBilTp.FieldByName('고객번호').AsString);
    if (Length(sGiroNo) = 12) then begin
      sSql := 'SELECT * FROM B2BTP WHERE GIRONO=:GIRONO ';
      UOpenSQL(qyTp, sSql, [sGiroNo]);
      if (qyTp.RecordCount > 0 ) then begin  //거래처가 없으면 하지 말아야지..
        UGetOrderNKey(qyTmp,sAPP_DATE,sPRJCODE,nKey);
        //거래내역 추가
        vData[00] := sAPP_DATE;
        vData[01] := nKey[0];
        vData[02] := nKey[1];
        vData[03] := FormatDateTime('yyyy-mm-dd',dtmMake.Date);
        vData[04] := FormatDateTime('yyyy-mm-dd',dtmOrder.Date);
        vData[05] := sPrjCode;//적용 프로젝트 코드
        vData[06] := qyTp.FieldByName('TPCODE').AsString;  //적용 거래처코드
        vData[07] := qyTp.FieldByName('TPNAME').AsString;
        vData[08] := fmMain.sPrjCode;//자사프로젝트코드
        vData[09] := fmMain.sTpCode;//자사거래처코드
        vData[10] := fmMain.sUserID;
        sSql := 'INSERT INTO  B2BORDER_LIST '
               +'(APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, ORDERDATE, TP_PRJCODE, TP_TPCODE, TP_NAME,'
               +' B2B_PRJCODE, B2B_TPCODE,  USERID,CONVERTDATA)'
               +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :ORDERDATE,:TP_PRJCODE,:TP_TPCODE, :TP_NAME,'
               +' :B2B_PRJCODE, :B2B_TPCODE,:USERID,''1'')';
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
          if (sPrjCode='0005') then
            vDet[05] := '서비스 이용료'
          else
            vDet[05] := 'MailBox 기본료';
          vDet[06] := '';
          nQty := 0;
          vDet[07] := nQty;
          vDet[08] := qyTp.FieldByName('DEF_AMOUNT').AsFloat;
          vDet[09] := qyTp.FieldByName('DEF_AMOUNT').AsFloat;//공급금액
          vDet[10] := (vDet[09] * 0.1) div 1 ;//부가세
          vDet[11] := vDet[09]+vDet[10];
          sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO,'
                 +' DIVI, ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT)'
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
          nQty := 0;
          vDet[07] := nQty;
          vDet[08] := qyTp.FieldByName('AS_AMOUNT').AsFloat;
          vDet[09] := qyTp.FieldByName('AS_AMOUNT').AsFloat;//공급금액
          vDet[10] := (vDet[09] * 0.1) div 1;//부가세
          vDet[11] := vDet[09]+vDet[10];
          sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO,'
                 +' DIVI, ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT )'
                 +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11)';
          UExecSQL(qyTmp, sSql, vDet);
        end;

        //송수신요금 추가.
        if (qyTp.FieldByName('AMOUNT_KIND').AsString='2') then begin
          sSql := 'SELECT   SUM(X.송수신) AS NQTY FROM '
                  +         ' ( SELECT  SUM(문서크기) AS 송수신 FROM 송신 WHERE ID=:P0'
                  +         '   UNION ALL'
                  +         '   SELECT  SUM(문서크기) AS 송수신 FROM 수신 WHERE ID=:P1 ) X ';
        end else begin
          sSql := 'SELECT SUM(X.송수신) AS NQTY FROM '
                  +         ' ( SELECT  COUNT(ID) AS 송수신 FROM 송신 WHERE ID=:P0'
                  +         '   UNION ALL'
                  +         '   SELECT  COUNT(ID) AS 송수신 FROM 수신 WHERE ID=:P1 ) X ';
        end;
        UOpenSQL(qyBil,sSql,[sGiroNo,sGiroNo]);
        if ( qyBil.RecordCount > 0) and (qyBil.FieldByName('NQTY').AsFloat > 0) then begin
          nQty := qyBil.FieldByName('NQTY').AsFloat;  //사용량
          sSql := 'SELECT * FROM B2BTP_AMOUNT'
                + ' WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ORDER BY NQTY';
          UOpenSql(qyAmount,sSql,[sPRJCODE,qyTp.FieldByName('TPCODE').AsString]);
          qyAmount.first;
          nSumQty :=0;
          while (not qyAmount.eof) and (nQty > 0) do begin
            //일련번호 가져오기
            vDet[03] := UGetOrdDetNKey(qyTmp,sAPP_DATE,[vDet[01],vDet[02]]);
            vDet[04] := qyTp.FieldByName('AMOUNT_KIND').AsString;//1:건별, 2:KByte별, 3:기타
            vDet[05] := '송수신 사용료';
                   //   5000(등급별 사용량)                1000 (사용량)
            if (qyAmount.FieldByName('NQTY').AsFloat >= (nQty+nSumQty)) then begin
              vDet[07] := nQty;
              vDet[08] := qyAmount.FieldByName('APP_AMOUNT').AsFloat;
              nQty := 0;
            end else begin
              vDet[07] := qyAmount.FieldByName('NQTY').AsFloat;
              vDet[08] := qyAmount.FieldByName('APP_AMOUNT').AsFloat;
//              vDet[08] := 0;
              nQty := nQty - qyAmount.FieldByName('NQTY').AsFloat;
              nSumQty := nSumQty + vDet[07];//계산한거는 빼야지..
            end;
            if ( qyTp.FieldByName('AMOUNT_KIND').AsString='2') then begin
              vDet[06] := 'Byte';//단위
              vDet[09] := (vDet[07] div 1024) * vDet[08];//공급금액
            end else begin
              vDet[06] := 'EA';//단위
              vDet[09] := (vDet[07]  * vDet[08]) div 1;//공급금액
            end;
            vDet[10] := (vDet[09] * 0.1) div 1;//부가세
            vDet[11] := vDet[09]+vDet[10];
            sSql := 'INSERT INTO  B2BORDER_DET (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, '
                   +' DIVI, ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT) '
                   +' VALUES (:P0, :P1, :P2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11)';
            UExecSQL(qyTmp, sSql, vDet);
            qyAmount.Next;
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
        UExecSql(qyTmp,sSql,[ qyTmp.FieldByName('ITEM_CNT').AsFloat,qyTmp.FieldByName('SUP_AMOUNT').AsFloat,
                                qyTmp.FieldByName('VAT_AMOUNT').AsFloat,qyTmp.FieldByName('TAX_AMOUNT').AsFloat,qyTmp.FieldByName('TAX_AMOUNT').AsFloat,
                                sAPP_DATE,vData[1],vData[2]]);

        //세금 계산서 넘기자.
        sSql := 'SELECT * FROM B2BORDER_LIST '
              + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
        UOpenSql(qyOrder,sSql,[sAPP_DATE,vData[1],vData[2]]);
        UTaxConv(sAPP_DATE,qyOrder);

      end;  //if (qyTp.RecordCount > 0 ) then
    end;//if (qyBilTp.FieldByName('고객번호').AsString >'') then begin
    qyBilTp.Next;
    pbDown.StepBy(1);
    Application.ProcessMessages;
  end;

end;

//거래처 컨버젼.
Procedure TfmConv.UTpConv(sPRJCODE,sKIND : String);
Var sSql,sISql,sTPCODE : String;
   nTPCODE:Integer;
   sGiroNO:String;
   vTmp :Array of Variant;
begin
  SetLength(vTmp,22);
  sTPCODE :='0000';
  sSql := 'SELECT * FROM 거래처등록코드';
  UOpenSQL(qyBil, sSql,[]);
  pbDown.Min := 0;
  pbDown.Max := qyBil.RecordCount;
    qyBil.first;
    While (Not qyBil.Eof) do begin
      sGiroNO := trim(qyBil.FieldByName('고객번호').AsString);
      if ( Length(sGiroNo) = 12) then begin
        sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND GIRONO=:GIRONO';
        UOpenSQL(qyTp, sSql,[sPRJCODE,sGiroNo]);
        if (qyTp.RecordCount > 0) then begin
          sISQL := 'UPDATE';
          sTPCode := qyTp.FieldByName('TPCODE').AsString;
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
        vTmp[02] := Copy(Trim(qyBil.FieldByName('회사명').AsString),1,60);
        vTmp[03] := StringReplace(Copy(Trim(qyBil.FieldByName('사업자번호').AsString),1,12),'-','',[rfReplaceAll]);
        vTmp[04] := Copy(Trim(qyBil.FieldByName('대표자명').AsString),1,40);
        vTmp[05] := Copy(Trim(qyBil.FieldByName('전화번호').AsString),1,20);

        vTmp[06] := '';//팩스번호
        vTmp[07] := COPY(Trim(qyBil.FieldByName('회사주소').AsString),1,100);
        vTmp[08] := cOPY(Trim(qyBil.FieldByName('부서').AsString),1,20);
        vTmp[09] := Copy(Trim(qyBil.FieldByName('이용자').AsString),1,40);
        vTmp[10] := Copy(Trim(qyBil.FieldByName('사용ID').AsString),1,10);
        vTmp[11] := Copy(Trim(qyBil.FieldByName('이메일').AsString),1,60);
        vTmp[12] := '';//우편번호
        vTmp[13] := Copy(Trim(qyBil.FieldByName('우편번호').AsString),1,6);//청구지우편번호
        vTmp[14] := Copy(qyBil.FieldByName('요금청구주소').AsString,1,100);
        sSql := 'SELECT  DEF_AMOUNT, AS_AMOUNT FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
        UOpenSQL(qyTmp, sSQl, [sPRJCODE]);
        vTmp[15] := qyTmp.FieldByName('DEF_AMOUNT').AsFLOAT; //기본요금
        vTmp[16] := qyTmp.FieldByName('AS_AMOUNT').AsFLOAT;     //유지보수료
        vTmp[17] := Copy(sGiroNo,1,12);
        vTmp[18] := Copy(Trim(qyBil.FieldByName('업태').AsString),1,60);     //유지보수료
        vTmp[19] := Copy(Trim(qyBil.FieldByName('종목').AsString),1,60);
        vTmp[20] := sKIND;
        vTmp[21] := Trim(qyBil.FieldByName('MAILBOXID').AsString);
        if (sISQL='INSERT') then begin
          sSql := 'INSERT INTO B2BTP (PRJCODE, TPCODE, TPNAME, REG_NO, BOSS_NAME, TEL_NO, FAX_NO,'
                + ' ADDRESS, USER_PART, USER_NAME, USER_ID, USER_EMAIL, ZIPCODE, RECV_ZIPCODE, RECV_ADDRESS,'
                + ' DEF_AMOUNT, AS_AMOUNT, GIRONO, UPTAE, JONGMOK, AMOUNT_KIND, MAILBOXID) '
                + ' VALUES (:PRJCODE, :TPCODE, :TPNAME, :REG_NO, :BOSS_NAME, :TEL_NO, :FAX_NO, :ADDRESS,'
                + ' :USER_PART, :USER_NAME, :USER_ID, :USER_EMAIL, :ZIPCODE, :RECV_ZIPCODE, :RECV_ADDRESS,'
                + ' :DEF_AMOUNT, :AS_AMOUNT, :GIRONO, :UPTAE, :JONGMOK, :AMOUNT_KIND, :MAILBOXID)';
                          //B2BPRJ_AMOUNT (요금정책) 카피하기
          UExecSQL(qyTmp, sSql, vTmp);
          sSql := 'INSERT INTO B2BTP_AMOUNT  '
                + ' SELECT PRJCODE, :TPCODE TPCODE, SERIALNO, NQTY, APP_AMOUNT FROM B2BPRJ_AMOUNT '
                + ' WHERE PRJCODE =:PRJCODE ';
          UExecSQL(qyTmp, sSql, [vTmp[1],vTmp[0]]);
        end else begin      //UPDATE
          sSql := 'UPDATE B2BTP SET'
                + ' PRJCODE=:P0, TPCODE=:P1, TPNAME=:P2, REG_NO=:P3, BOSS_NAME=:P4, TEL_NO=:P5, FAX_NO=:P6,'
                + ' ADDRESS=:P7, USER_PART=:P8, USER_NAME=:P9, USER_ID=:10, USER_EMAIL=:P11, ZIPCODE=:P12,'
                + ' RECV_ZIPCODE=:P13, RECV_ADDRESS=:P14, GIRONO=:P17,'  //AS_AMOUNT,DEF_AMOUNT는 수정일때 반영 암함.
                + ' UPTAE=:P18, JONGMOK=:P19, AMOUNT_KIND=:P20, MAILBOXID=:P21'
                + ' WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ';
          UExecSQL(qyTmp, sSql, [vTmp[0],vTmp[1],vTmp[2],vTmp[3],vTmp[4],vTmp[5],vTmp[6],vTmp[7],vTmp[8],vTmp[9],vTmp[10],
                 vTmp[11],vTmp[12],vTmp[13],vTmp[14],vTmp[17],vTmp[18],vTmp[19],vTmp[20],vTmp[21],
                  vTmp[0],vTmp[1]]);
        end;
      end;
      qyBil.Next;
      pbDown.StepBy(1);
      Application.ProcessMessages;
  end;
end;

//ODBC설정
function TfmConv.URegODBC:Boolean;
Var Reg:TRegistry;
  ZString,sODBC:String;
begin
  sODBC := 'B2B_Billing';
  if Not (opB2B.Execute) then begin
    MessageDlg('파일을 선택하지 않아 변환이 중지되었습니다.', mtInformation,[mbOk], 0);
    Result := false;
    edFileName.Text :='';
    Exit;
  end;

  ZString:=opB2b.FileName; //-> 경로명
  edFileName.Text := ExtractFileName(ZString);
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
end;
procedure TfmConv.UTaxConv(sAPP_DATE:String;qyOrder:TQuery);
Var sSql,sPRJNAME : String;
   nKey : Array [0..1] of integer;
   vData : Array of Variant;
begin
    SetLength(vData,24);
    //이미 작성된 세금계산서가 있는지 확인한다.
    sSql := 'SELECT APP_DATE FROM B2BTAX_LIST WHERE APP_DATE=:APPDATE AND OKEY1=:OKEY1 AND OKEY2=:OKEY2'
          + ' AND TP_PRJCODE = :PRJCODE';
    UOpenSQL(qyTmp,sSQl,[sAPP_DATE, qyOrder.FieldByName('SerialNo1').AsInteger, qyOrder.FieldByName('SerialNo2').AsString, qyOrder.FieldByName('TP_PRJCODE').AsString]);
    if (qyTmp.RecordCount > 0 ) then begin
      MessageDlg('세금계산서가 발행된 거래명세서입니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    //일련번호를 가져온다.
    if Not UGetTaxNKey(qyTmp,sAPP_DATE, qyOrder.FieldByName('TP_PRJCODE').AsString,nKey) then begin
      MessageDlg('프로젝트코드에서 일련번호를 가져오지 못했습니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    //프로젝트명을 가져온다. 계산서 리스트이 비고에 프로젝트 명을 넣어줄것을 요청
    sSql := 'SELECT PRJNAME FROM B2BPRJ WHERE PRJCODE = :PRJCODE';
    UOpenSQL(qyTmp,sSQl,[qyOrder.FieldByName('TP_PRJCODE').AsString]);
    sPRJNAME := qyTmp.fieldbyname('PRJNAME').AsString;
    //TP거래처 정보를 가져온다.
    sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ORDER BY PRJCODE, TPCODE';
    UOpenSQL(qyTp,sSql,[qyOrder.FieldByName('TP_PRJCODe').AsString, qyOrder.FieldByName('TP_TPCODe').AsString]);
    //마스터를 Insert한다.
    sSql := 'INSERT INTO B2BTAX_LIST '
           +' (APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, B2B_PRJCODE,B2B_TPCODE, TP_PRJCODE,'
           +'  TP_TPCODE, TP_REG_NO, TP_NAME,TP_BOSSNAME, TP_ADDRESS, TP_UPTAE,TP_JONGMOK, ITEM_CNT,'
           +'  SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, TOTAL_AMOUNT, TAX_DIVI, USERID,OKEY1,OKEY2,CONVERTDATA,BIGO)'
           +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :B2B_PRJCODE,:B2B_TPCODE,:TP_PRJCODE,'
           +' :TP_TPCODE, :TP_REG_NO, :TP_NAME, :TP_BOSSNAME, :TP_ADDRESS,:TP_UPTAE, :TP_JONGMOK, :ITEM_CNT,'
           +' :SUP_AMOUNT, :VAT_AMOUNT, :TAX_AMOUNT,:TOTAL_AMOUNT,:TAX_DIVI, :USERID, :OKEY1, :OKEY2,''1'',:BIGO)';
    vData[0] := sAPP_DATE;
    vData[1] := nKey[0];
    vData[2] := nKey[1];
    vData[3] := qyOrder.FieldValues['MAKEDATE'];
    vData[4] := qyOrder.FieldByName('B2B_PRJCODE').AsString;
    vData[5] := qyOrder.FieldByName('B2B_TPCODE').AsString;
    vData[6] := qyOrder.FieldByName('TP_PRJCODE').Asstring;
    vData[7] := qyOrder.FieldByName('TP_TPCODE').AsString;
    vData[8] := qyTp.FieldByName('REG_NO').AsString;
    vData[9] := qyTp.FieldByName('TPNAME').AsString;
    vData[10] := qyTp.FieldByName('BOSS_NAME').AsString;
    vData[11] := qyTp.FieldByName('ADDRESS').AsString;
    vData[12] := qyTp.FieldByName('UPTAE').AsString;
    vData[13] := qyTp.FieldByName('JONGMOK').AsString;
    vData[14] := qyOrder.FieldByName('ITEM_CNT').AsFloat;
    vData[15] := qyOrder.FieldByName('SUP_AMOUNT').AsFloat;
    vData[16] := qyOrder.FieldByName('VAT_AMOUNT').AsFloat;
    vData[17] := qyOrder.FieldByName('TAX_AMOUNT').AsFloat;
    vData[18] := qyOrder.FieldByName('TAX_AMOUNT').AsFloat;//세금계산서에는 연체금액을 포함하지 않는다.
    vData[19] := '20';//영수/청구 여부는 기본 '20:청구'로 한다.
    vData[20] := fmMain.sUserID;
    vData[21] := qyOrder.FieldByName('SERIALNO1').AsInteger;
    vData[22] := qyOrder.FieldByName('SERIALNO2').AsInteger;
    vData[23] := sPRJNAME;
    UExecSQL(qyTmp,sSql,vData);
    //디테일을 Insert한다.(송수신요금 제외)
    sSQL := ' INSERT INTO B2BTAX_DET SELECT D.APP_DATE, :SERIALNO11, :SERIALNO21, ROWNUM SERIALNO, '
          + ' (SELECT L.MAKEDATE FROM B2BORDER_LIST L'
          + '   WHERE L.APP_DATE=D.APP_DATE AND L.SERIALNO1=D.SERIALNO1 AND L.SERIALNO2=D.SERIALNO2) MAKEDATE,'
          + ' D.ITEMNAME, D.ITEMSIZE, D.ITEM_CNT, D.BASIC_AMOUNT, D.SUP_AMOUNT, D.VAT_AMOUNT, D.TAX_AMOUNT, '''' BIGO '
          + ' FROM B2BORDER_DET D WHERE D.APP_DATE=:APP_DATE AND D.SERIALNO1=:SERIALNO1 '
          + '                           AND D.SERIALNO2=:SERIALNO2 AND D.DIVI=''3''';
    UExecSQL(qyTmp,sSql,[vData[1],vData[2],vData[0],vData[21],vData[22]]);
    //송수신요금 합계,
    sSQL := ' SELECT  DIVI, COUNT(DIVI) DIVI_CNT, SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT)/SUM(ITEM_CNT) BASIC_AMOUNT, '
          + ' SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT, SUM(TAX_AMOUNT) TAX_AMOUNT '
          + ' FROM B2BORDER_DET  '
          + ' WHERE APP_DATE=:APPDATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND DIVI < ''3'''
          + ' GROUP BY DIVI'         ;
    UOpenSQL(qyTmp,sSql,[vData[0],vData[21],vData[22]]);
    qyTmp.First;
    while (not qyTmp.Eof) do begin
      if (qyTmp.FieldByName('DIVI').AsString <> null) then begin
        //일련번호를 가져온다.
        vData[3] := UGetTaxDetNKey(qyTmp1,vData[0],[vData[1],vData[2]]);
        vData[4] := qyOrder.FieldValues['MAKEDATE'];
        vData[5] := '송수신 이용료';
          if (qyTmp.FieldByName('DIVI').AsString='1') then
            vData[6] := 'EA'
          else
            vData[6] := 'Byte';

        vData[7] := qyTmp.FieldByName('ITEM_CNT').AsInteger;
        //요율 단계를 2개 이상 거친거는 단가의 의미가 없다.
        if (qyTmp.FieldByName('DIVI_CNT').AsInteger > 1) then begin
          vData[8] := 0;
        end else begin
          vData[8] := qyTmp.FieldByName('BASIC_AMOUNT').AsFloat;
        end;
        vData[9] := qyTmp.FieldByName('SUP_AMOUNT').AsFloat;
        vData[10] := qyTmp.FieldByName('VAT_AMOUNT').AsFloat;
        vData[11] := qyTmp.FieldByName('TAX_AMOUNT').AsFloat;
        vData[12] := '';//비고
        sSQL := ' INSERT INTO B2BTAX_DET ( APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, MAKEDATE, ITEMNAME, ITEMSIZE, '
              + ' ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, BIGO )'
              + ' VALUES( :P0, :P1, :P2, :P3, :P4, :P5, :P6, :P7, :P8, :P9, :P10, :P11, :P12)';
        UExecSQL(qyTmp1,sSql,[vData[0],vData[1],vData[2],vData[3], vData[4], vData[5], vData[6],
                 vData[7],vData[8], vData[9], vData[10], vData[11],vData[12]]);
      end;
      qyTmp.Next;
    end;
end;

procedure TfmConv.FormCreate(Sender: TObject);
begin
  qyTmp.Close;
  qyTmp.Open;
  cbFind.Clear;
  qyTmp.First;
  cbFind.Items.Add('프로젝트를 선택하여 주세요');
  while not(qyTmp.Eof) do begin
    cbFind.Items.Add(qyTmp.FieldByName('PRJCODE').AsString+':'+qyTmp.FieldByName('PRJNAME').AsString);
    qyTmp.Next;
  end;
  cbFind.ItemIndex := 0;
  dtmApp.Date := now;
  dtmMake.Date := now;
  dtmOrder.date := now;
end;

procedure TfmConv.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  myDb.Close;
  Action := cafree;
end;

procedure TfmConv.acSearchExecute(Sender: TObject);
var sTmp, sSql,sDate : String;
begin
  pbDown.Position := 0;
  Application.ProcessMessages;
  sTmp := cbFind.Items[cbFind.ItemIndex];
  if (opB2b.FileName = '') then begin
    MessageDlg(sTmp+' 변환할 파일을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;
  if (cbFind.ItemIndex <= 0) then begin
    MessageDlg(sTmp+' 프로젝트명을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;
  if (MessageDlg(sTmp+' 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;
  sDate := FormatDateTime('yyyymm',dtmAPP.Date);
  sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
  sSql := 'SELECT  AMOUNT_KIND FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
  UOpenSQL(qyTmp, sSQl, [sTmp]);
  try
    UStartTransaction;
    UAmountConv(sTmp, sDate);
    UCommit;
    MessageDlg('자료 변환하는데 성공하였습니다.',mtConfirmation,[mbOk],0);
    if (sTmp='0005') then begin
      MessageDlg('프로젝트 코드가 [0005:ERP PRO]는 [MailBox 기본료]라는 항목명이'+#13+
                 ' [서비스 이용료]로 적용 되어집니다.',mtConfirmation,[mbOk],0);
    end;
  except
    URollback;
    MessageDlg('자료 변환하는데 실패하였습니다.',mtConfirmation,[mbOk],0);
  end;
end;

procedure TfmConv.acCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmConv.acInsertExecute(Sender: TObject);
var sTmp, sSql : String;
begin
  pbDown.Position := 0;
  Application.ProcessMessages;
  sTmp := cbFind.Items[cbFind.ItemIndex];
  if (opB2b.FileName = '') then begin
    MessageDlg(sTmp+' 변환할 파일을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;
  if (MessageDlg(sTmp+' 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;
  if (cbFind.ItemIndex <= 0) then begin
    MessageDlg(sTmp+' 프로젝트명을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;
  sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
  sSql := 'SELECT  AMOUNT_KIND FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
  UOpenSQL(qyTmp, sSQl, [sTmp]);
  try
    UStartTransaction;
    UTpConv(sTmp, qyTmp.FieldByName('Amount_Kind').AsString);
    UCommit;
    MessageDlg('자료 변환하는데 성공하였습니다.',mtConfirmation,[mbOk],0);
  except
    URollback;
    MessageDlg('자료 변환하는데 실패하였습니다.',mtConfirmation,[mbOk],0);
  end;
end;

procedure TfmConv.acPrintExecute(Sender: TObject);
begin
  MessageDlg('아직 구현되지 않은 기능입니다.',mtConfirmation,[mbOk],0);
end;

procedure TfmConv.acOpenExecute(Sender: TObject);
var sSql : String;
begin
  if (not URegODBC) then begin
    //ODBC등록하다 오류나면 멈춰야지.
    Exit;
  end;
  myDb.Close;
  myDb.Connected := true;
  try
    sSql := 'DROP INDEX IX_RECV_ID ON 수신';
    UExecSQL(qyBil,sSql,[]);
  except
  end;
  sSql := 'CREATE INDEX IX_RECV_ID ON 수신(ID)';
  UExecSQL(qyBil,sSql,[]);
  try
    sSql := 'DROP INDEX IX_SEND_ID  ON 송신';
    UExecSQL(qyBil,sSql,[]);
  except
  end;

  sSql := 'CREATE INDEX IX_SEND_ID ON 송신(ID)';
  UExecSQL(qyBil,sSql,[]);
  try
    sSql := 'DROP INDEX IX_TP_ID  ON 거래처등록코드';
    UExecSQL(qyBil,sSql,[]);
  except
  end;
  sSql := 'CREATE INDEX IX_TP_ID ON 거래처등록코드(고객번호)';
  UExecSQL(qyBil,sSql,[]);
  cbFind.ItemIndex := 0;
end;

end.
