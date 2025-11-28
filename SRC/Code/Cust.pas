unit Cust;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List, ImgList, ActnList, DB, DBTables, StdCtrls, ComCtrls,
  ToolWin, ExtCtrls, Grids, DBGrids;

type
  TfmList1 = class(TfmList)
    qyTp: TQuery;
    qyTpPRJCODE: TStringField;
    qyTpTPCODE: TStringField;
    qyTpTPNAME: TStringField;
    qyTpREG_NO: TStringField;
    qyTpBOSS_NAME: TStringField;
    qyTpTEL_NO: TStringField;
    qyTpFAX_NO: TStringField;
    qyTpADDRESS: TStringField;
    qyTpUSER_PART: TStringField;
    qyTpUSER_NAME: TStringField;
    qyTpUSER_EMAIL: TStringField;
    qyTpZIPCODE: TStringField;
    qyTpRECV_ZIPCODE: TStringField;
    qyTpRECV_ADDRESS: TStringField;
    qyTpDEF_AMOUNT: TFloatField;
    qyTpAS_AMOUNT: TFloatField;
    qyTpGIRONO: TStringField;
    qyTpUPTAE: TStringField;
    qyTpJONGMOK: TStringField;
    qyTpAMOUNT_KIND: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acSearchExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmList1: TfmList1;

implementation

{$R *.dfm}

procedure TfmList1.FormCreate(Sender: TObject);
begin
  inherited;
  acSearch.Execute;
end;

procedure TfmList1.acInsertExecute(Sender: TObject);
begin
  qyTp.Insert;
end;

procedure TfmList1.acModifyExecute(Sender: TObject);
begin
  qyTp.Edit;
end;

procedure TfmList1.acDeleteExecute(Sender: TObject);
begin
  if (qyTp.Active) and (qyTp.RecordCount > 0) then begin
    if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then
      try
        qyTp.Delete;
        qyTp.ApplyUpdates;
      except
        MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
        qyTp.CancelUpdates;
      end;
    end;
  end;
end;

procedure TfmList1.acPrintExecute(Sender: TObject);
begin
  MessageDlg('출력물 준비중입니다.',mtConfirmation,[mbOk],0);

end;

procedure TfmList1.acSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'Select * from B2BTP';
  sCondi := 'Where ';
  Case cbFind.ItemIndex of
    0 : begin
      sCondi := sCondi + 'PRJCODE like '+Trim(edFind.Text)+'%';
    end;
    1 : begin
      sCondi := sCondi + 'TPCODE like '+Trim(edFind.Text)+'%';
    end;
    2 : begin
      sCondi := sCondi + 'TPNAME like '+Trim(edFind.Text)+'%';
    end;
    3 : begin
      sCondi := sCondi + 'GIRONO like '+Trim(edFind.Text)+'%';
    end;
    else begin
      sCondi := '';
    end;
  end;
  With qyTp do
  begin
    close;
    SQL.Text := sSql + sCondi;
    Open;
  end;

end;

end.
