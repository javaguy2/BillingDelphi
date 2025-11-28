unit order;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List2, Grids, DBGrids, ComCtrls, ImgList, ActnList, DB,
  StdCtrls, ToolWin, ExtCtrls, DBTables, Menus, Mask, DBCtrls,DateUtils,
  Gauges, ComObj, ShellAPI;
type
  TfmOrder = class(TfmList2)
    TS2: TTabSheet;
    DBGrid1: TDBGrid;
    qyOrder: TQuery;
    updOrder: TUpdateSQL;
    qyDet: TQuery;
    updDet: TUpdateSQL;
    dsDet: TDataSource;
    qyOrderMAKEDATE: TDateTimeField;
    qyOrderORDERDATE: TDateTimeField;
    qyOrderTP_PRJCODE: TStringField;
    qyOrderTP_TPCODE: TStringField;
    qyOrderB2B_PRJCODE: TStringField;
    qyOrderB2B_TPCODE: TStringField;
    qyOrderSUP_AMOUNT: TFloatField;
    qyOrderVAT_AMOUNT: TFloatField;
    qyOrderDLY_AMOUNT: TFloatField;
    qyOrderTOTAL_AMOUNT: TFloatField;
    qyOrderDCDATE: TDateTimeField;
    qyOrderDMDATE: TDateTimeField;
    qyOrderUSERID: TStringField;
    qyTmp: TQuery;
    qyDetSERIALNO2: TFloatField;
    qyDetSERIALNO: TFloatField;
    qyDetDIVI: TStringField;
    qyDetITEMNAME: TStringField;
    qyDetITEMSIZE: TStringField;
    qyDetITEM_CNT: TFloatField;
    qyDetBASIC_AMOUNT: TFloatField;
    qyDetSUP_AMOUNT: TFloatField;
    qyDetVAT_AMOUNT: TFloatField;
    dtpAppDate: TDateTimePicker;
    qyOrderAPP_DATE: TStringField;
    qyOrderTAX_AMOUNT: TFloatField;
    qyDetAPP_DATE: TStringField;
    qyDetTAX_AMOUNT: TFloatField;
    qyOrderITEM_CNT: TFloatField;
    popOrd: TPopupMenu;
    N2: TMenuItem;
    qyTp: TQuery;
    qyDetSERIALNO1: TFloatField;
    popPrt: TPopupMenu;
    N3: TMenuItem;
    C1: TMenuItem;
    cbPrj: TComboBox;
    edFind2: TEdit;
    qlFind: TLabel;
    qyOrderTP_NAME: TStringField;
    N4: TMenuItem;
    popDel: TPopupMenu;
    MenuItem1: TMenuItem;
    acDelConv: TAction;
    DBEdit1: TDBEdit;
    qyOrderSERIALNO1: TFloatField;
    qyOrderSERIALNO2: TFloatField;
    Excel1: TMenuItem;
    qryExcel: TQuery;
    ggExcelConv: TGauge;
    qryExcelATP_TPCODE: TStringField;
    qryExcelARECV_ADDRESS: TStringField;
    qryExcelARECV_ZIPCODE: TStringField;
    qryExcelATPNAME: TStringField;
    Excel2: TMenuItem;
    N1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acSearchExecute(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure C1Click(Sender: TObject);
    procedure cbFindSelect(Sender: TObject);
    procedure cbPrjEnter(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure acDelConvExecute(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure ExcelConv(AQuery: TQuery; gGauge: TGauge; sFileName : String);
    procedure Excel2Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOrder: TfmOrder;

implementation

uses OrderIn, OrderDetIn,BillingUtil, MAIN, prtorder, prtGiro, prtLabel, saveExcelTemplate;

{$R *.dfm}

procedure TfmOrder.FormCreate(Sender: TObject);
begin
  inherited;
  dtpAppDate.Date := IncMonth(Now,-1);
   pcMain.ActivePageIndex := 0;
end;

procedure TfmOrder.acDeleteExecute(Sender: TObject);
var sSql : String;
   nKey1, nKey2, nKey3 : Integer;
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
        if (qyOrder.Active) and (qyOrder.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            UStartTransaction;
            try
              qyOrder.Delete;
              qyOrder.ApplyUpdates;
              UCommit;
            except
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
              qyOrder.CancelUpdates;
              URollback;
            end;
            qyOrder.CommitUpdates;
          end;
        end;
    end;
    1 : begin
        if (qyDet.Active) and (qyDet.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            try
              UStartTransaction;
              //지우기
              sSql := 'DELETE FROM B2BORDER_DET WHERE APP_DATE=:APP_DATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND SERIALNO=:SERIALNO';
              nKey1 := qyDet.FieldValues['SerialNo1'];
              nKey2 := qyDet.FieldValues['SerialNo2'];
              nKey3 := qyDet.FieldValues['SerialNo'];
              UExecSQL(qyTmp,sSql,[qyOrder.FieldValues['APP_DATE'],nKey1,nKey2,nKey3]);
              //일련번호 정리하기
              sSql := 'UPDATE B2BORDER_DET SET SERIALNO=SERIALNO-1 '
                     +'WHERE APP_DATE=:APP_DATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND SERIALNO>:SERIALNO';
              UExecSQL(qyTmp,sSql,[qyOrder.FieldValues['APP_DATE'],nKey1,nKey2,nKey3]);
              //합계 재계산
              sSql := 'SELECT SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
                    + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BORDER_DET '
                    + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
              UOpenSql(qyTmp,sSql,[qyOrder.FieldValues['APP_DATE'],qyOrder.FieldValues['SerialNo1'],qyOrder.FieldValues['SerialNo2']]);
              sSql := 'UPDATE B2BORDER_LIST '
                    + ' SET ITEM_CNT =:P1, SUP_AMOUNT=:P2, VAT_AMOUNT =:P3, TAX_AMOUNT=:P4'
                    + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
              if (qyTmp.FieldValues['ITEM_CNT']= null) then begin//디테일이 하나도 없을때..
                UExecSql(qyTmp,sSql,[ 0,0,
                                      0,0,
                                      qyOrder.FieldValues['APP_DATE'],qyOrder.FieldValues['SerialNo1'],
                                      qyOrder.FieldValues['SerialNo2']]);
              end else begin
                UExecSql(qyTmp,sSql,[ qyTmp.FieldValues['ITEM_CNT'],qyTmp.FieldValues['SUP_AMOUNT'],
                                      qyTmp.FieldValues['VAT_AMOUNT'],qyTmp.FieldValues['TAX_AMOUNT'],
                                      qyOrder.FieldValues['APP_DATE'],qyOrder.FieldValues['SerialNo1'],
                                      qyOrder.FieldValues['SerialNo2']]);
              end;
              sSql := 'UPDATE B2BORDER_LIST '
                    + ' SET TOTAL_AMOUNT=TAX_AMOUNT+DLY_AMOUNT'
                    + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
              UExecSql(qyTmp,sSql,[ qyOrder.FieldValues['APP_DATE'],qyOrder.FieldValues['SerialNo1'],
                                    qyOrder.FieldValues['SerialNo2']]);
              UCommit;
            except
              URollback;
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
            end;
            qyDet.CommitUpdates;
          end;
        end;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmOrder.acInsertExecute(Sender: TObject);
var sSql,sPrjCode :String;
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
      if (qyOrder.Active) then begin
        fmOrderIn := TfmOrderIn.Create(Application);
        qyOrder.Insert;
        //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
        if (cbPrj.ItemIndex > 0) then  begin
          sPrjCode := UGetPRJCODE(cbPrj.Items[cbPrj.ItemIndex]);
          qyOrder.FieldValues['TP_PRJCODe'] := sPRJCODE;
        end;
        qyOrder.FieldValues['APP_DATE'] := FormatDateTime('YYYYMM',dtpAppDate.Date);
        qyOrder.FieldValues['MAKEDATE'] := FormatDateTime('YYYY-MM-DD',Now);
        qyOrder.FieldValues['ORDERDATE'] := FormatDateTime('YYYY-MM-DD',Now);
        qyOrder.FieldValues['B2B_TPCODE'] := fmMain.sTpCODE;
        qyOrder.FieldValues['B2B_PRJCODE'] := fmMain.sPRJCODE;
        qyOrder.FieldValues['Item_CNT'] := 0;
        qyOrder.FieldValues['Total_Amount'] := 0;
        qyOrder.FieldValues['Tax_Amount'] := 0;
        qyOrder.FieldValues['Sup_Amount'] := 0;
        qyOrder.FieldValues['Vat_Amount'] := 0;
        qyOrder.FieldValues['DLY_Amount'] := 0;

        fmOrderIn.ShowModal;
      end;
    end;
    1 : begin
      if (qyDet.Active) then begin
        qyDet.Insert;
        qyDet.FieldValues['APP_DATE'] := qyOrder.FieldValues['APP_DATE'];
        qyDet.FieldValues['SERIALNO1'] := qyOrder.FieldValues['SERIALNO1'];
        qyDet.FieldValues['SERIALNO2'] := qyOrder.FieldValues['SERIALNO2'];
        qyDet.FieldValues['Item_CNT'] := 0;
        qyDet.FieldValues['BASIC_Amount'] := 0;
        qyDet.FieldValues['Tax_Amount'] := 0;
        qyDet.FieldValues['Sup_Amount'] := 0;
        qyDet.FieldValues['Vat_Amount'] := 0;
        sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE';
        UOpenSQL(qyTmp,sSQL,[qyOrder.FieldValues['TP_PRJCODE'],qyOrder.FieldValues['TP_TPCODE']]);
        if (qyTmp.RecordCount > 0) then begin
          qyDet.FieldValues['DIVI'] := qyTmp.FieldValues['Amount_Kind'];
        end;
        fmOrdDetIn := TfmOrdDetIn.Create(Application);
        fmOrdDetIn.qyTpA.Open;
        fmOrdDetIn.ShowModal;
      end;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmOrder.acModifyExecute(Sender: TObject);
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
      if (qyOrder.Active)and (qyOrder.RecordCount > 0) then begin
        qyOrder.EDIT;
        fmOrderIn := TfmOrderIn.Create(Application);
        fmOrderIn.ShowModal;
      end;
    end;
    1 : begin
      if (qyDet.Active)and (qyOrder.RecordCount > 0) then begin
        qyDet.Edit;
        fmOrdDetIn := TfmOrdDetIn.Create(Application);
        fmOrdDetIn.qyTpA.Open;
        fmOrdDetIn.ShowModal;
      end;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmOrder.acPrintExecute(Sender: TObject);
var BM : TBookMark;
begin
  inherited;
  bm := qyOrder.GetBookmark;
  try
    if (qyOrder.Active)and (qyOrder.RecordCount > 0) then begin
      qyDet.First;
      fmPrtOrder := TfmPrtOrder.Create(Application);
      fmPrtOrder.qrOrder.Preview;
    end;
  finally
    qyOrder.GotoBookmark(bm);
    qyOrder.FreeBookmark(bm);
  end;
end;

procedure TfmOrder.acSearchExecute(Sender: TObject);
Var sSql,sCondi,sTmp: String;
    nKey1, nKey2  : Integer;
begin
  nKey1 := 0;
  nKey2 := 0;
  qyOrder.DisableControls;
  if (qyOrder.Active) And (qyOrder.RecordCount>0) then begin
    nKey1 :=  qyOrder.FieldValues['SerialNo1'];
    nKey2 :=  qyOrder.FieldValues['SerialNo2'];
  end;
  sSql := 'SELECT * FROM B2BORDER_LIST ';
  sCondi := ' Where APP_DATE='''+FormatDateTime('YYYYMM',dtpAppDate.Date)+'''';
  if (not fmMain.bAdmin) then begin
    sCondi := sCondi +' AND USERID='''+fmMain.sUserID+''' ';
  end;
  //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
  if (cbPrj.ItemIndex > 0) then  begin
    sTmp := cbPrj.Items[cbPrj.ItemIndex];
    sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
    sCondi := sCondi + ' AND ' + 'TP_PRJCODE = '''+Trim(sTmp)+'''';
  end;
  //전체,거래처상호,작성일,일련번호
 Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + ' AND TP_NAME like :P1%';
    end;
    2 : begin
      if (edFind.Text > '') and (edFind2.Text > '') then begin
        sCondi := sCondi + ' AND ' + ' MAKEDATE BETWEEN  :P1 AND :P2 ';
      end;
    end;
    3 : begin
      sCondi := sCondi + ' AND ' + 'SERIALNO2 BETWEEN :P1 AND :P2';
    end;
  end;
  sCondi := sCondi + ' Order By APP_DATE, SerialNo1, SerialNo2';
  With qyOrder do
  begin
    close;
    SQL.Text := sSql + sCondi;
    Case cbFind.ItemIndex of
      1   : begin
        Params[0].Value := '%'+edFind.Text+'%';
      end;
      2,3 : begin
        Params[0].Value := edFind.Text;
        Params[1].Value := edFind2.Text;
      end;
    end;
    Open;
  end;
  if (nKey1 > 0) and (nKey2 > 0) then begin
    qyOrder.Locate('SerialNo1;SerialNo2',VarArrayOf([nKey1,nKey2]),[]);
  end;
  qyOrder.EnableControls;
  With qyDet do begin
    Close;
    Open;
  end;

  //Excel를 위해 Open
  sSql := '';
  sCondi := '';

  sSql := 'SELECT (A.TP_TPCODE) AS ATP_TPCODE, (B.TPNAME) AS ATPNAME, (B.RECV_ADDRESS) AS ARECV_ADDRESS, (B.RECV_ZIPCODE) AS ARECV_ZIPCODE FROM B2BORDER_LIST A, B2BTP B';
  sCondi := ' WHERE A.APP_DATE = ''' + FormatDateTime('YYYYMM',dtpAppDate.Date) + '''';
  if (not fmMain.bAdmin) then begin
      sCondi := sCondi +' AND A.USERID='''+fmMain.sUserID+''' ';
  end;

  //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
  if (cbPrj.ItemIndex > 0) then  begin
    sTmp := cbPrj.Items[cbPrj.ItemIndex];
    sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
    sCondi := sCondi + ' AND ' + 'A.TP_PRJCODE = '''+Trim(sTmp)+'''';
  end;

  //전체,거래처상호,작성일,일련번호
  Case cbFind.ItemIndex of
     1 : begin
       sCondi := sCondi + ' AND A.TP_NAME like :P1';
     end;
     2 : begin
       if (edFind.Text > '') and (edFind2.Text > '') then begin
         sCondi := sCondi + ' AND ' + ' A.MAKEDATE BETWEEN  :P1 AND :P2 ';
       end;
     end;
     3 : begin
       sCondi := sCondi + ' AND ' + 'A.SERIALNO2 BETWEEN :P1 AND :P2';
     end;
   end;

   sCondi := sCondi + ' AND B.PRJCODE = A.TP_PRJCODE AND B.TPCODE = A.TP_TPCODE';
   sCondi := sCondi + ' Order By A.TP_NAME';

  With qryExcel do begin
       Close;
       SQL.Text := sSql + sCondi;
       Case cbFind.ItemIndex of
            1 : begin
                   Params[0].Value := '%'+edFind.Text+'%';
                end;
          2,3 : begin
                   Params[0].Value := edFind.Text;
                   Params[1].Value := edFind2.Text;
                end;
       end;
       Open;
  end;
end;

procedure TfmOrder.N2Click(Sender: TObject);
Var sSql : String;
   nKey : Array [0..1] of integer;
   vData : Array of Variant;
begin
  nKey[0] := 0;
  nKey[1] := 0;
  try
    SetLength(vData,23);
    UStartTransaction;
    vData[0] := qyOrder.FieldValues['APP_DATE'];//YYYYMM
    //이미 작성된 세금계산서가 있는지 확인한다.
    sSql := 'SELECT APP_DATE,SERIALNO1,SERIALNO2 FROM B2BTAX_LIST WHERE APP_DATE=:APPDATE AND OKEY1=:OKEY1 AND OKEY2=:OKEY2';
    UOpenSQL(qyTmp,sSQl,[vData[0], qyOrder.FieldValues['SerialNo1'], qyOrder.FieldValues['SerialNo2']]);
    if (qyTmp.RecordCount > 0 ) then begin
      if MessageDlg('세금계산서가 발행된 거래명세서입니다.'+#13+'다시 발행하시겠습니까?',mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
        Exit;
      end;
      nKey[0] := qyTmp.FieldValues['SERIALNO1'];
      nKey[1] := qyTmp.FieldValues['SERIALNO2'];

      sSql := 'DELETE FROM B2BTAX_LIST WHERE APP_DATE=:APPDATE AND SERIALNO1=:KEY1 AND SERIALNO2=:KEY2';
      UExecSQL(qyTmp,sSQl,[vData[0], nKEY[0], nKEY[1]]);

    end;
    if (nKey[0] =0) and (nKey[1]=0) then begin
    //nKEy에 값이 있는 경우는 거래명세서에서 계산서를 재발행할때 기존번호 가지고 옴.
      //일련번호를 가져온다.
      if Not UGetTaxNKey(qyTmp,vData[0], qyOrder.FieldValues['TP_PRJCODE'],nKey) then begin
        MessageDlg('프로젝트코드에서 일련번호를 가져오지 못했습니다.',mtConfirmation,[mbOk],0);
        Exit;
      end;
    end;
    //TP거래처 정보를 가져온다.
    sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ORDER BY PRJCODE, TPCODE';
    UOpenSQL(qyTp,sSql,[qyOrder.FieldValues['TP_PRJCODE'], qyOrder.FieldValues['TP_TPCODE']]);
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
    //마스터를 Insert한다.
    sSql := 'INSERT INTO B2BTAX_LIST '
           +' (APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, B2B_PRJCODE,B2B_TPCODE, TP_PRJCODE,'
           +'  TP_TPCODE, TP_REG_NO, TP_NAME,TP_BOSSNAME, TP_ADDRESS, TP_UPTAE,TP_JONGMOK, ITEM_CNT,'
           +'  SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, TOTAL_AMOUNT, TAX_DIVI, USERID,OKEY1,OKEY2)'
           +' VALUES (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :B2B_PRJCODE,:B2B_TPCODE,:TP_PRJCODE,'
           +' :TP_TPCODE, :TP_REG_NO, :TP_NAME, :TP_BOSSNAME, :TP_ADDRESS,:TP_UPTAE, :TP_JONGMOK, :ITEM_CNT,'
           +' :SUP_AMOUNT, :VAT_AMOUNT, :TAX_AMOUNT,:TOTAL_AMOUNT,:TAX_DIVI, :USERID, :OKEY1, :OKEY2)';
    UExecSQL(qyTmp,sSql,vData);
    //디테일을 Insert한다.(송수신요금 제외)
    sSQL := ' INSERT INTO B2BTAX_DET SELECT APP_DATE, :SERIALNO11, :SERIALNO21, ROWNUM SERIALNO, '
          + ' (SELECT MAKEDATE FROM B2BORDER_LIST L WHERE L.APP_DATE=D.APP_DATE AND L.SERIALNO1=D.SERIALNO1 AND L.SERIALNO2=D.SERIALNO2) MAKEDATE,'
          + ' ITEMNAME, ITEMSIZE, ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, '''' BIGO '
          + ' FROM B2BORDER_DET D WHERE APP_DATE=:APP_DATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND DIVI>=''3''';
    UExecSQL(qyTmp,sSql,[vData[1],vData[2],vData[0],vData[21],vData[22]]);
    //일련번호를 가져온다.
    sSQL := ' SELECT  MAX(SERIALNO)+1 SERIALNO FROM B2BTAX_DET '
          + ' WHERE APP_DATE=:APPDATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2';
    UOpenSQL(qyTmp,sSql,[vData[0],vData[1],vData[2]]);
    if (qyTmp.FieldValues['SERIALNO']=null) then
      vData[3] := 1
    else
      vData[3] := qyTmp.FieldValues['SERIALNO'];
    //송수신요금 합계,
    sSQL := ' SELECT DIVI, SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT)/SUM(ITEM_CNT) BASIC_AMOUNT, '
          + ' SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT, SUM(TAX_AMOUNT) TAX_AMOUNT '
          + ' FROM B2BORDER_DET D '
          + ' WHERE APP_DATE=:APPDATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND DIVI < ''3'''
          + ' GROUP BY DIVI';
    UOpenSQL(qyTmp,sSql,[vData[0],vData[21],vData[22]]);
    //내용이 있어야 항목을 추가하지..
    if (qyTmp.recordcount > 0 ) then begin
      vData[4] := qyOrder.FieldValues['MAKEDATE'];
      vData[5] := '송수신 이용료';
      if (qyTmp.FieldValues['DIVI']='2')then
        vData[6] := 'Byte'
      else
        vData[6] := 'EA';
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
    UCommit;
    MessageDlg('세금계산서가 발행되었습니다.',mtConfirmation,[mbOk],0);
  except
    URollback;
    MessageDlg('발행 중 오류가 발행하여 발행이 취소되었습니다.',mtWarning,[mbOk],0);
  end;
end;

procedure TfmOrder.C1Click(Sender: TObject);
begin
  inherited;
  if (qyOrder.Active)and (qyOrder.RecordCount > 0) then begin
    fmPrtGiro := TfmPrtGiro.Create(Application);
    fmPrtGiro.qyOrder.Close;
    fmPrtGiro.qyOrder.SQL.Text := qyOrder.Sql.Text;
    fmPrtGiro.qyOrder.Params.AssignValues(qyOrder.Params);
    fmPrtGiro.qyOrder.Open;
    fmPrtGiro.dtmTerm1.Date := StartOfTheMonth( qyOrder.FieldValues['MAKEDATE']);
    fmPrtGiro.dtmTerm2.Date := EndOfTheMonth( qyOrder.FieldValues['MAKEDATE']);
    fmPrtGiro.dtmNabgi.Date := qyOrder.FieldValues['ORDERDATE'];
    fmPrtGiro.ShowModal;
  end;
end;

procedure TfmOrder.cbFindSelect(Sender: TObject);
begin
  //전체,거래처코드,작성일,일련번호
  Case cbFind.ItemIndex of
    -1, 0 : begin
      edFind.Text :='';
      edFind.Visible := false;
      qlFind.Visible := false;
      edFind2.Text :='';
      edFind2.Visible := false;
    end;
    1 : begin
      edFind.Visible := true;
      edFind2.Text :='';
      qlFind.Visible := false;
      edFind2.Visible := false;
    end;
    2 : begin
      edFind.Visible := true;
      edFind.Text :=FormatDateTime('yyyy/mm/dd',Now);
      edFind2.Text :=edFind.Text;
      qlFind.Visible := true;
      edFind2.Visible := true;
    end;
    3 : begin
      edFind.Visible := true;
      edFind.Text :='1';
      edFind2.Text :='9999';
      qlFind.Visible := true;
      edFind2.Visible := true;
    end;
  end;
end;

procedure TfmOrder.cbPrjEnter(Sender: TObject);
var sSql : String;
begin
  sSql := 'SELECT PRJCODE, PRJNAME FROM B2BPRJ ORDER BY PRJCODE';
  UOpenSql(qyTmp, sSql, []);
  cbPrj.Clear;
  cbPrj.Items.Add('전체프로젝트검색');
  While (not qyTmp.Eof) do begin
    cbPrj.Items.Add(qyTmp.FieldValues['PRJCODE']+':'+qyTmp.FieldValues['PRJNAME']);
    qyTmp.Next;
  end;
  qyTmp.Close;
  cbPrj.ItemIndex := 0;

end;

procedure TfmOrder.N4Click(Sender: TObject);
var bm : TBookMark;
begin
  if (qyOrder.Active)and (qyOrder.RecordCount > 0) then begin
    qyOrder.DisableControls;
    bm := qyOrder.GetBookmark;
    try
      fmPrtLabel := TfmPrtLabel.Create(Application);
      fmPrtLabel.qrLabel.DataSet := qyOrder;
      fmPrtLabel.qrLabel.Preview;
    finally
      qyOrder.GotoBookmark(bm);
      qyOrder.FreeBookmark(bm);
      qyOrder.EnableControls;
    end;
  end;

end;

procedure TfmOrder.acDelConvExecute(Sender: TObject);
var sSql,sPRJCODE : String;
begin
  Case pcMain.ActivePageIndex of
    0 : begin
        if (qyOrder.Active) and (qyOrder.RecordCount > 0) then begin
          if (cbPrj.ItemIndex <= 0) then  begin
            MessageDlg('프로젝트 코드로 검색한 후에 삭제하여야 합니다.'
                      +'프로젝트 코드로 검색한 후 다시 삭제하세요',mtWarning,[mbOK],0);
            exit;
          end;
          if (MessageDlg('자료를 삭제하면 그 동안 진행한 자료가 전부 삭제됩니다.'+#13+'계속 진행하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            if (MessageDlg('해당 프로젝트의 자동 변환된 자료가 전부 삭제됩니다.'+#13+'계속 진행하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
              UStartTransaction;
              try
                sSql := 'DELETE FROM B2BORDER_LIST Where CONVERTDATA=''1'' AND APP_DATE=:APP_DATE';
                //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
                sPrjCode := UGetPRJCODE(cbPrj.Items[cbPrj.ItemIndex]);
                sSql := sSql + ' AND TP_PRJCODE=:P1';
                UExecSql(qyTmp, sSql, [FormatDateTime('YYYYMM',dtpAppDate.Date),sPRJCODE]);
                UCommit;
              except
                URollback;
                MessageDlg('자료를 삭제하는 중에 오류가 발생하였습니다.'+'잠시 후에 다시 시도하여 주세요.',mtConfirmation,[mbYes,mbNo],0);
              end;
            end;
          end;
        end;
    end;
  end;
  acSearch.Execute;
end;

procedure TfmOrder.Excel1Click(Sender: TObject);
begin
   inherited;
   ggExcelConv.Visible := True;
   ExcelConv(qryExcel,ggExcelConv,Caption); //엑셀변환 프로시져 호출
   ggExcelConv.Visible := False;
end;

procedure TfmOrder.ExcelConv(AQuery: TQuery; gGauge: TGauge; sFileName : String);
var
   XL, XArr, XTitle: Variant;
   i, j, k : Integer;
   SaveDialog1: TSaveDialog;
const
   XLChar: array[1..256] of string =
    (' A',' B',' C',' D',' E',' F',' G',' H',' I',' J',' K',' L',' M',' N',' O',
     ' P',' Q',' R',' S',' T',' U',' V',' W',' X',' Y',' Z',
     'AA','AB','AC','AD','AE','AF','AG','AH','AI','AJ','AK','AL','AM','AN','AO',
     'AP','AQ','AR','AS','AT','AU','AV','AW','AX','AY','AZ',
     'BA','BB','BC','BD','BE','BF','BG','BH','BI','BJ','BK','BL','BM','BN','BO',
     'BP','BQ','BR','BS','BT','BU','BV','BW','BX','BY','BZ',
     'CA','CB','CC','CD','CE','CF','CG','CH','CI','CJ','CK','CL','CM','CN','CO',
     'CP','CQ','CR','CS','CT','CU','CV','CW','CX','CY','CZ',
     'DA','DB','DC','DD','DE','DF','DG','DH','DI','DJ','DK','DL','DM','DN','DO',
     'DP','DQ','DR','DS','DT','DU','DV','DW','DX','DY','DZ',
     'EA','EB','EC','ED','EE','EF','EG','EH','EI','EJ','EK','EL','EM','EN','EO',
     'EP','EQ','ER','ES','ET','EU','EV','EW','EX','EY','EZ',
     'FA','FB','FC','FD','FE','FF','FG','FH','FI','FJ','FK','FL','FM','FN','FO',
     'FP','FQ','FR','FS','FT','FU','FV','FW','FX','FY','FZ',
     'GA','GB','GC','GD','GE','GF','GG','GH','GI','GJ','GK','GL','GM','GN','GO',
     'GP','GQ','GR','GS','GT','GU','GV','GW','GX','GY','GZ',
     'HA','HB','HC','HD','HE','HF','HG','HH','HI','HJ','HK','HL','HM','HN','HO',
     'HP','HQ','HR','HS','HT','HU','HV','HW','HX','HY','HZ',
     'IA','IB','IC','ID','IE','IF','IG','IH','II','IJ','IK','IL','IM','IN','IO',
     'IP','IQ','IR','IS','IT','IU','IV');
begin
      if AQuery.FieldCount > 256 then begin
         Application.MessageBox('선택된 필드가 너무 많습니다.', '데이타베이스 정보 !!!', mb_OK);
         Exit;
      end;

      SaveDialog1 := TSaveDialog.Create(Application);
      SaveDialog1.InitialDir := '.\Excel';

      try
        //참고로 sFileName은 22가 MAX LENGTH입니다. 참고 하십시요.
        sFileName := '거래명세서정보';
        SaveDialog1.FileName := sFileName;
        if SaveDialog1.Execute then
           sFileName := SaveDialog1.FileName
        else
         begin
            SaveDialog1.Free;
            SaveDialog1 := nil;
            Exit;
         end;
      finally
        SaveDialog1.Free;
        SaveDialog1 := nil;
      end;

      //타이틀 처리변수
      XTitle := VarArrayCreate([1, AQuery.FieldCount], VarVariant);
      //데이타 처리변수
      XArr := VarArrayCreate([1, AQuery.FieldCount], VarVariant);

      try
         //엑셀을 실행
         XL := CreateOLEObject('Excel.Application');
      except
         Application.MessageBox('Excel이 설치되어 있지 않습니다.', '경고!!', mb_OK);
         Exit;
      end;
      XL.WorkBooks.Add; //새로운 페이지 생성
      i := 1;
      k := 1;

      while i <= AQuery.FieldCount do begin
         XTitle[i] := AQuery.Fields[i-1].DisplayLabel;
         Inc(i);
      end;
      //타이틀처리
      XL.Range['A1', XLChar[AQuery.FieldCount] + '1'].Value := XTitle;

      gGauge.MinValue := 0;
      gGauge.MaxValue := AQuery.RecordCount;
      AQuery.First;
      while Not AQuery.EOF do begin
         j := 1;
         while j <= AQuery.FieldCount do begin
               if AQuery.Fields[j-1].DataType = ftString then
                  begin
                     if Not AQuery.Fields[j-1].Isnull then
                        XArr[j] := '''' + AQuery.Fields[j-1].Value
                     else
                        XArr[j] := '';
                  end
               else
                  begin
                     if Not AQuery.Fields[j-1].Isnull then
                        XArr[j] := AQuery.Fields[j-1].Value
                      else
                        XArr[j] := 0;
                  end;
               Inc(j);
         end;
         //셀에 값을 넣는다.
         XL.Range['A' + IntToStr(k+1),
            XLChar[AQuery.FieldCount] + IntToStr(k+1)].Value := XArr;
         AQuery.Next;

         //게이지 상태 처리
         gGauge.Progress := k;
         Inc(k);
      end;
      //셀 크기 조정
      XL.Range['A1', XLChar[AQuery.FieldCount] + IntToStr(k)].Select;
      XL.Selection.Columns.AutoFit;
      XL.Range['A1', 'A1'].Select;
      Application.ProcessMessages;
      XL.DisplayAlerts := False;  // Discard unsaved files....
      XL.ActiveWorkBook.SaveAs(SFileName); {파일로 저장}
      XL.Quit;
      ShellExecute(GetDesktopWindow, 'open','Excel', PChar(SFileName), nil, SW_SHOWNORMAL);
      AQuery.First;
      gGauge.Progress := 0;
end;

procedure TfmOrder.Excel2Click(Sender: TObject);
var BM : TBookMark;
begin
  inherited;
  bm := qyOrder.GetBookmark;
  try
    if (qyOrder.Active)and (qyOrder.RecordCount > 0) then begin
      qyDet.First;
       Order2Excel(fmMain.exePath+'거래명세서.xls');
    end;
  finally
    qyOrder.GotoBookmark(bm);
    qyOrder.FreeBookmark(bm);
  end;

end;

procedure TfmOrder.N1Click(Sender: TObject);
var BM : TBookMark;
begin
  inherited;
  bm := qyOrder.GetBookmark;
  try
    if (qyOrder.Active)and (qyOrder.RecordCount > 0) then begin
      while (not qyOrder.Eof) do begin
       	DetailList(fmMain.exePath+'상세내역.xls');
        qyOrder.Next;
      end;
    end;
  finally
    qyOrder.GotoBookmark(bm);
    qyOrder.FreeBookmark(bm);
  end;

end;

end.
