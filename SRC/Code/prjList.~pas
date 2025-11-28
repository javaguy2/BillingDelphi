unit prjList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List2, DB, DBTables, ImgList, ActnList, Grids, DBGrids,
  ComCtrls, StdCtrls, ToolWin, ExtCtrls, Mask, DBCtrls;

type
  TfmPrjList = class(TfmList2)
    upsPrj: TUpdateSQL;
    qyPrj: TQuery;
    qyPrjPRJCODE: TStringField;
    qyPrjPRJNAME: TStringField;
    qyPrjAMOUNT_KIND: TStringField;
    qyPrjDEF_AMOUNT: TFloatField;
    qyPrjAS_AMOUNT: TFloatField;
    qyPrjNKEY1: TFloatField;
    qyPrjNKEY2: TFloatField;
    qyPrjAPP_DATE: TStringField;
    qyPrjOKEY2: TFloatField;
    qyTmp: TQuery;
    TS2: TTabSheet;
    DBGrid1: TDBGrid;
    dsAmount: TDataSource;
    DBEdit1: TDBEdit;
    updAmount: TUpdateSQL;
    qyAmount: TQuery;
    qyAmountPRJCODE: TStringField;
    qyAmountSERIALNO: TFloatField;
    qyAmountNQTY: TFloatField;
    qyAmountAPP_AMOUNT: TFloatField;
    qyPrjOKEY1: TFloatField;
    procedure acSearchExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure dgListDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    fMetaRec : TMetaRec;
  end;

var
  fmPrjList: TfmPrjList;

implementation
uses prjIn, PrjAIN;
{$R *.dfm}

procedure TfmPrjList.acSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'Select * from B2BPRJ';
  sCondi := ' Where ';
  Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + 'PRJCODE like '''+Trim(edFind.Text)+'%''';
    end;
    2 : begin
      sCondi := sCondi + 'PRJNAME like '''+Trim(edFind.Text)+'%''';
    end;
    else begin
      sCondi := '';
    end;
  end;
  With qyPRJ do
  begin
    close;
    SQL.Text := sSql + sCondi+' ORDER BY PRJCODE';
    Open;
  end;
  qyAmount.Close;
  QyAmount.Open;

end;

procedure TfmPrjList.acInsertExecute(Sender: TObject);
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
      qyPrj.Insert;
      fmPrjIn := TfmPrjIn.Create(Application);

      qyPrj.FieldValues['Amount_KIND'] :='1';
      qyPrj.FieldValues['AS_AMOUNT'] :=0;
      qyPrj.FieldValues['DEF_AMOUNT'] :=0;
      qyPrj.FieldValues['APP_DATE'] :=FormatDateTime('yyyymm',NOW);
      //마지막 프로젝트 코드 검색하기
      qyTmp.close;
      qyTmp.SQL.Text :='SELECT MAX(PRJCODE) PRJCODE FROM B2BPRJ ORDER BY PRJCODE';
      qyTmp.Open;
      if (qyTmp.FieldValues['PRJCODE']=null) then
        fmPrjIn.edLastPrjCode.Text :='0000'
      else
        fmPrjIn.edLastPrjCode.Text :=qyTmp.FieldValues['PRJCODE'];
      //마지막 프로젝트 구분 검색하기
      qyTmp.close;
      qyTmp.SQL.Text :='SELECT MAX(NKEY1) NKEY1, Max(OKEY1) OKEY1 FROM B2BPRJ ORDER BY PRJCODE';
      qyTmp.Open;
      if (qyTmp.FieldValues['NKey1']=null) then
        qyPrj.FieldValues['NKey1'] :=0
      else
        qyPrj.FieldValues['NKey1'] :=qyTmp.FieldValues['NKey1']+1;
      if (qyTmp.FieldValues['OKey1']=null) then
        qyPrj.FieldValues['OKey1'] :=0
      else
        qyPrj.FieldValues['OKey1'] :=qyTmp.FieldValues['OKey1']+1;
      qyTmp.Close;
      qyPrj.FieldValues['NKey2'] :='0';
      qyPrj.FieldValues['OKey2'] :='0';
      fmPrjIn.ShowModal;
    end;
    1  : begin
      qyAMOUNT.Insert;
      fmPrjAIn := TfmPrjAIn.Create(Application);
      qyAmount.FieldValues['PRJCODE'] :=qyPrj.FieldValues['PRJCODE'];
      fmPrjAIn.ShowModal;
    end;
  end;
//  acSearch.Execute;

end;

procedure TfmPrjList.acModifyExecute(Sender: TObject);
begin
  inherited;
  Case pcMain.ActivePageIndex of
    0 : begin
        fmPrjIn := TfmPrjIn.Create(Application);
        qyPrj.Edit;
        //마지막 프로젝트 코드 검색하기
        qyTmp.close;
        qyTmp.SQL.Text :='SELECT MAX(PRJCODE) PRJCODE FROM B2BPRJ ORDER BY PRJCODE';
        qyTmp.Open;
        if (qyTmp.FieldValues['PRJCODE']=null) then
          fmPrjIn.edLastPrjCode.Text :='0000'
        else
          fmPrjIn.edLastPrjCode.Text :=qyTmp.FieldValues['PRJCODE'];
        //마지막 프로젝트 구분 검색하기
        qyTmp.close;
        fmPrjIn.ShowModal;
    end;
    1 : begin
        fmPrjAIn := TfmPrjAIn.Create(Application);
        qyAmount.Edit;
        fmPrjAIn.ShowModal;
    end;
  end;

end;

procedure TfmPrjList.acDeleteExecute(Sender: TObject);
begin
  Case pcMain.ActivePageIndex of
    0 : begin
        if (qyPRJ.Active) and (qyPRJ.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            try
              qyPRJ.Delete;
              qyPRJ.ApplyUpdates;
            except
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
              qyPRJ.CancelUpdates;
            end;
          end;
        end;
    end;
    1  : begin
        if (qyAmount.Active) and (qyAmount.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            try
              qyAmount.Delete;
              qyAmount.ApplyUpdates;
            except
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
              qyAmount.CancelUpdates;
            end;
            qyAmount.CommitUpdates;
          end;
        end;
    end;
  end;
end;

procedure TfmPrjList.acCloseExecute(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfmPrjList.FormCreate(Sender: TObject);
begin
  inherited;
  fMetaRec.stField := TStringList.Create;
  fMetaRec.stResult := TStringList.Create;
  pcMain.ActivePageIndex := 0;
  acSearch.Execute;

end;

procedure TfmPrjList.acPrintExecute(Sender: TObject);
begin
  inherited;
  MessageDlg('출력물 준비중입니다.',mtConfirmation,[mbOk],0);

end;

procedure TfmPrjList.dgListDblClick(Sender: TObject);
var i : integer;
begin
  inherited;//mdiChild일때 처리 구문이 들어 있다.
  if (FormStyle = fsNormal) then begin
    for i := 0 to (fMetaRec.stField.Count -1) do begin
      fMetaRec.stResult.add(qyPRJ.FieldByName(fMetaRec.stField.Strings[i]).AsString);
    end;
    ModalResult := mrOk;
  end;

end;

end.
