unit taxlist;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List2, Grids, DBGrids, ComCtrls, ImgList, ActnList, DB,
  StdCtrls, ToolWin, ExtCtrls, DBTables, Menus, Mask, DBCtrls;

type
  TfmTax = class(TfmList2)
    TS2: TTabSheet;
    DBGrid1: TDBGrid;
    qyTax: TQuery;
    updTax: TUpdateSQL;
    qyDet: TQuery;
    updDet: TUpdateSQL;
    dsDet: TDataSource;
    qyTaxMAKEDATE: TDateTimeField;
    qyTaxTP_PRJCODE: TStringField;
    qyTaxTP_TPCODE: TStringField;
    qyTaxB2B_PRJCODE: TStringField;
    qyTaxB2B_TPCODE: TStringField;
    qyTaxSUP_AMOUNT: TFloatField;
    qyTaxVAT_AMOUNT: TFloatField;
    qyTaxTOTAL_AMOUNT: TFloatField;
    qyTaxDCDATE: TDateTimeField;
    qyTaxDMDATE: TDateTimeField;
    qyTaxUSERID: TStringField;
    qyTmp: TQuery;
    qyDetSERIALNO: TFloatField;
    qyDetITEMNAME: TStringField;
    qyDetITEMSIZE: TStringField;
    qyDetITEM_CNT: TFloatField;
    qyDetBASIC_AMOUNT: TFloatField;
    qyDetSUP_AMOUNT: TFloatField;
    qyDetVAT_AMOUNT: TFloatField;
    dtpAppDate: TDateTimePicker;
    qyTaxAPP_DATE: TStringField;
    qyTaxTAX_AMOUNT: TFloatField;
    qyDetAPP_DATE: TStringField;
    qyDetTAX_AMOUNT: TFloatField;
    qyTaxITEM_CNT: TFloatField;
    qyTaxTP_REG_NO: TStringField;
    qyTaxTP_NAME: TStringField;
    qyTaxTP_ADDRESS: TStringField;
    qyTaxTP_UPTAE: TStringField;
    qyTaxTP_JONGMOK: TStringField;
    qyTaxTAX_DIVI: TStringField;
    qyTaxBIGO: TStringField;
    qyTaxREMARK: TStringField;
    qyDetMAKEDATE: TDateTimeField;
    qyDetBIGO: TStringField;
    qyTaxTP_BOSSNAME: TStringField;
    qlFind: TLabel;
    edFind2: TEdit;
    cbPrj: TComboBox;
    popEdit: TPopupMenu;
    N1: TMenuItem;
    cbDivi: TComboBox;
    popDel: TPopupMenu;
    MenuItem1: TMenuItem;
    acDelConv: TAction;
    DBEdit1: TDBEdit;
    qyTaxSERIALNO1: TFloatField;
    qyTaxSERIALNO2: TFloatField;
    qyTaxOKEY1: TFloatField;
    qyTaxOKEY2: TFloatField;
    qyDetSERIALNO1: TFloatField;
    qyDetSERIALNO2: TFloatField;
    popPrt: TPopupMenu;
    MenuItem2: TMenuItem;
    N2: TMenuItem;
    acTaxOld: TAction;
    procedure FormCreate(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acSearchExecute(Sender: TObject);
    procedure cbPrjEnter(Sender: TObject);
    procedure cbFindSelect(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure acDelConvExecute(Sender: TObject);
    procedure acTaxOldExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTax: TfmTax;

implementation

uses TaxIn, TaxDetIn,BillingUtil, MAIN, prtTax, TaxDivi, prtTaxNew;

{$R *.dfm}

procedure TfmTax.FormCreate(Sender: TObject);
begin
  inherited;
  pcMain.ActivePageIndex := 0;
  dtpAppDate.Date := IncMonth(Now,-1);
end;

procedure TfmTax.acDeleteExecute(Sender: TObject);
var sSql : String;
   nKey1, nKey2, nKey3 : Integer;
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
        if (qyTax.Active) and (qyTax.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            UStartTransaction;
            try
              qyTax.Delete;
              qyTax.ApplyUpdates;
              UCommit;
            except
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
              qyTax.CancelUpdates;
              URollback;
            end;
            qyTax.CommitUpdates;
          end;
        end;
    end;
    1 : begin
        if (qyDet.Active) and (qyDet.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            try
              UStartTransaction;
              //지우기
              sSql := 'DELETE FROM B2BTAX_DET WHERE APP_DATE=:APP_DATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND SERIALNO=:SERIALNO';
              nKey1 := qyDet.FieldValues['SerialNo1'];
              nKey2 := qyDet.FieldValues['SerialNo2'];
              nKey3 := qyDet.FieldValues['SerialNo'];
              UExecSQL(qyTmp,sSql,[qyTax.FieldValues['APP_DATE'],nKey1,nKey2,nKey3]);
              //일련번호 정리하기
              sSql := 'UPDATE B2BTAX_DET SET SERIALNO=SERIALNO-1 '
                     +'WHERE APP_DATE=:APP_DATE AND SERIALNO1=:SERIALNO1 AND SERIALNO2=:SERIALNO2 AND SERIALNO>:SERIALNO';
              UExecSQL(qyTmp,sSql,[qyTax.FieldValues['APP_DATE'],nKey1,nKey2,nKey3]);
              //합계 재계산
              sSql := 'SELECT SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
                    + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BTAX_DET '
                    + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
              UOpenSql(qyTmp,sSql,[qyTax.FieldValues['APP_DATE'],qyTax.FieldValues['SerialNo1'],qyTax.FieldValues['SerialNo2']]);
              sSql := 'UPDATE B2BTAX_LIST '
                    + ' SET ITEM_CNT =:P1, SUP_AMOUNT=:P2, VAT_AMOUNT =:P3, TAX_AMOUNT=:P4, TOTAL_AMOUNT =:P5'
                    + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
              if (qyTmp.FieldValues['ITEM_CNT']= null) then begin//디테일이 하나도 없을때..
                UExecSql(qyTmp,sSql,[ 0,0,
                                      0,0,0,
                                      qyTax.FieldValues['APP_DATE'],qyTax.FieldValues['SerialNo1'],
                                      qyTax.FieldValues['SerialNo2']]);
              end else begin
                UExecSql(qyTmp,sSql,[ qyTmp.FieldValues['ITEM_CNT'],qyTmp.FieldValues['SUP_AMOUNT'],
                                      qyTmp.FieldValues['VAT_AMOUNT'],qyTmp.FieldValues['TAX_AMOUNT'],
                                      qyTmp.FieldValues['TAX_AMOUNT'],qyTax.FieldValues['APP_DATE'],
                                      qyTax.FieldValues['SerialNo1'],qyTax.FieldValues['SerialNo2']]);
              end;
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

procedure TfmTax.acInsertExecute(Sender: TObject);
var sPRJCODE:String;
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
      if (qyTax.Active)  then begin
        qyTax.Insert;
        //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
        if (cbPrj.ItemIndex > 0) then  begin
          sPrjCode := UGetPRJCODE(cbPrj.Items[cbPrj.ItemIndex]);
          qyTax.FieldValues['TP_PRJCODE'] := sPRJCODE;
        end;
        qyTax.FieldValues['APP_DATE'] := FormatDateTime('YYYYMM',dtpAppDate.Date);
        qyTax.FieldValues['MAKEDATE'] := FormatDateTime('YYYY-MM-DD',Now);
        qyTax.FieldValues['TAX_DIVI'] := '20';//10:영수. 20:청구, 30:결재, 40:보류.
        qyTax.FieldValues['B2B_TPCODE'] := fmMain.sTpCODE;
        qyTax.FieldValues['B2B_PRJCODE'] := fmMain.sPRJCODE;
        qyTax.FieldValues['Item_CNT'] := 0;
        qyTax.FieldValues['Total_Amount'] := 0;
        qyTax.FieldValues['Tax_Amount'] := 0;
        qyTax.FieldValues['Sup_Amount'] := 0;
        qyTax.FieldValues['Vat_Amount'] := 0;

        fmTaxIn := TfmTaxIn.Create(Application);
        fmTaxIn.ShowModal;
      end;
    end;
    1 : begin
      if (qyDet.Active) then begin
        qyDet.Insert;
        qyDet.FieldValues['APP_DATE'] := qyTax.FieldValues['APP_DATE'];
        qyDet.FieldValues['SERIALNO1'] := qyTax.FieldValues['SERIALNO1'];
        qyDet.FieldValues['SERIALNO2'] := qyTax.FieldValues['SERIALNO2'];
        qyDet.FieldValues['MAKEDATE'] := qyTax.FieldValues['MAKEDATE'];
        fmTaxDetIn := TfmTaxDetIn.Create(Application);
        fmTaxDetIn.ShowModal;
      end;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmTax.acModifyExecute(Sender: TObject);
begin
  inherited;

  Case pcMain.ActivePageIndex of
    0 : begin
      if (qyTax.Active) and (qyTax.RecordCount > 0) then begin
        qyTax.EDIT;
        fmTaxIn := TfmTaxIn.Create(Application);
        fmTaxIn.ShowModal;
      end;
    end;
    1 : begin
      if (qyDet.Active) and (qyDet.RecordCount > 0) then begin
        qyDet.Edit;
        fmTaxDetIn := TfmTaxDetIn.Create(Application);
        fmTaxDetIn.ShowModal;
      end;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmTax.acPrintExecute(Sender: TObject);
begin
  inherited;
  if (qyTax.Active) and (qyTax.RecordCount > 0) then begin
    qyDet.First;
    fmPrtTaxNew := TfmPrtTaxNew.Create(Application);
    fmPrtTaxNew.qyTax.Close;
    fmPrtTaxNew.qyTax.Sql.Text:= qyTax.Sql.Text;
    fmPrtTaxNew.qyTax.Params.AssignValues(qyTax.Params);
    fmPrtTaxNew.qyTax.Open;
    fmPrtTaxNew.qyDet.Close;
    fmPrtTaxNew.qyDet.Sql.Text:= qyDet.Sql.Text;
    fmPrtTaxNew.qyDet.Params.AssignValues(qyDet.Params);
    fmPrtTaxNew.qyDet.Open;
    fmPrtTaxNew.qrTax.Preview;
  end;
end;

procedure TfmTax.acSearchExecute(Sender: TObject);
Var sSql,sCondi,sTmp: String;
    nKey1, nKey2  : Integer;
begin
  nKey1 := 0;
  nKey2 := 0;
  qyTax.DisableControls;
  if (qyTax.Active) And (qyTax.RecordCount>0) then begin
    nKey1 :=  qyTax.FieldValues['SerialNo1'];
    nKey2 :=  qyTax.FieldValues['SerialNo2'];
  end;
  sSql := 'SELECT T.*, P.GIRONO FROM B2BTAX_LIST T, B2BTP P ';
  sCondi := ' WHERE T.APP_DATE=:P0 AND T.TP_PRJCODE=P.PRJCODE AND T.TP_TPCODE = P.TPCODE ';
  //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
  if (cbPrj.ItemIndex > 0) then  begin
    sTmp := cbPrj.Items[cbPrj.ItemIndex];
    sTmp := Copy(sTmp, 1, Pos(':',sTmp)-1);
    sCondi := sCondi + ' AND ' + 'TP_PRJCODE = '''+Trim(sTmp)+'''';
  end;
  //전체,거래처상호,작성일,일련번호
 Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + ' AND TP_NAME like :P1';
    end;
    2 : begin
      if (edFind.Text > '') and (edFind2.Text > '') then begin
        sCondi := sCondi + ' AND MAKEDATE BETWEEN  :P1 AND :P2 ';
      end;
    end;
    3 : begin
      sCondi := sCondi + ' AND SERIALNO2 BETWEEN :P1 AND :P2';
    end;
    4 : begin
      sCondi := sCondi + ' AND P.GIRONO LIKE :P1';
    end;
  end;
  Case cbDivi.ItemIndex of
    1 : sCondi := sCondi + ' AND TAX_DIVI = ''10''';
    2 : sCondi := sCondi + ' AND TAX_DIVI = ''20''';
    3 : sCondi := sCondi + ' AND TAX_DIVI = ''30''';
    4 : sCondi := sCondi + ' AND TAX_DIVI = ''40''';
  end;
  if (not fmMain.bAdmin) then begin
    sCondi := sCondi +' AND USERID='''+fmMain.sUserID+''' ';
  end;
  sCondi := sCondi + ' Order By APP_DATE, SerialNo1, SerialNo2';
  With qyTax do
  begin
    close;
    SQL.Text := sSql + sCondi;
    Params[0].Value := FormatDateTime('YYYYMM',dtpAppDate.Date);
    Case cbFind.ItemIndex of
      1   : begin
        Params[1].Value := '%'+edFind.Text+'%';
      end;
      2,3 : begin
        Params[1].Value := edFind.Text;
        Params[2].Value := edFind2.Text;
      end;
      4 : begin
        Params[1].Value := '%'+edFind.Text+'%';
      end;
    end;
    Open;
  end;
  if (nKey1 > 0) and (nKey2 > 0) then begin
    qyTax.Locate('SerialNo1;SerialNo2',VarArrayOf([nKey1,nKey2]),[]);
  end;
  With qyDet do begin
    Close;
    Open;
  end;
  qyTax.EnableControls;
end;

procedure TfmTax.cbPrjEnter(Sender: TObject);
var sSql : String;
begin
  sSql := 'SELECT PRJCODE, PRJNAME FROM B2BPRJ WHERE PRJCODE > '' ''';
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

procedure TfmTax.cbFindSelect(Sender: TObject);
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
    4 : begin
      edFind.Visible := true;
      edFind2.Text :='';
      qlFind.Visible := false;
      edFind2.Visible := false;
    end;
  end;
end;

procedure TfmTax.N1Click(Sender: TObject);
begin
  inherited;
  if (cbdivi.ItemIndex > 0)then begin
    fmTaxDivi := TfmTaxDivi.Create(Application);
    fmTaxDivi.ShowModal;
  end else begin
    MessageDlg('검색 조건에서 영수/청구 구분을 선택하지 않았습니다.'+#13+'검색 조건에서 선택하시고 다시 시도하세요.',mtConfirmation,[mbOk],0);
  end;
end;

procedure TfmTax.acDelConvExecute(Sender: TObject);
var sSql,sPRJCODE : String;
begin
  Case pcMain.ActivePageIndex of
    0 : begin
        if (qyTax.Active) and (qyTax.RecordCount > 0) then begin
          if (cbPrj.ItemIndex <= 0) then  begin
            MessageDlg('프로젝트 코드로 검색한 후에 삭제하여야 합니다.'
                      +'프로젝트 코드로 검색한 후 다시 삭제하세요',mtWarning,[mbOK],0);
            exit;
          end;
          if (MessageDlg('자료를 삭제하면 그 동안 진행한 자료가 전부 삭제됩니다.'+#13+'계속 진행하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            if (MessageDlg('해당 프로젝트의 자동 변환된 자료가 전부 삭제됩니다.'+#13+'계속 진행하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
              UStartTransaction;
              try
                sSql := 'DELETE FROM B2BTAX_LIST WHERE CONVERTDATA=''1'' AND APP_DATE=:APP_DATE';
                //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
                sPrjCode := UGetPRJCODE(cbPrj.Items[cbPrj.ItemIndex]);
                sSql := sSql + ' AND TP_PRJCODE='''+sPRJCODE+'''';
                UExecSql(qyTmp, sSql, [FormatDateTime('YYYYMM',dtpAppDate.Date)]);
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

procedure TfmTax.acTaxOldExecute(Sender: TObject);
begin
  inherited;
  if (qyTax.Active) and (qyTax.RecordCount > 0) then begin
    qyDet.First;
    fmPrtTax := TfmPrtTax.Create(Application);
    fmPrtTax.qyTax.Close;
    fmPrtTax.qyTax.Sql.Text:= qyTax.Sql.Text;
    fmPrtTax.qyTax.Params.AssignValues(qyTax.Params);
    fmPrtTax.qyTax.Open;
    fmPrtTax.qyDet.Close;
    fmPrtTax.qyDet.Sql.Text:= qyDet.Sql.Text;
    fmPrtTax.qyDet.Params.AssignValues(qyDet.Params);
    fmPrtTax.qyDet.Open;
    fmPrtTax.qrTax.Preview;
  end;

end;

end.
