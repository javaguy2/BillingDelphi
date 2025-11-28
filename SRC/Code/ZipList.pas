unit ZipList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List, ImgList, ActnList, DB, StdCtrls, ComCtrls, ToolWin,
  ExtCtrls, Grids, DBGrids, DBTables;

type
  TfmZipList = class(TfmList)
    qyZip: TQuery;
    updZip: TUpdateSQL;
    qyTmp: TQuery;
    qyZipNSEQ: TFloatField;
    qyZipZIPCODE: TStringField;
    qyZipSIDO: TStringField;
    qyZipGUGUN: TStringField;
    qyZipDONG: TStringField;
    qyZipRI: TStringField;
    qyZipST_BUNJI: TStringField;
    qyZipED_BUNJI: TStringField;
    procedure acSearchExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure dgListDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    fMetaRec : TMetaRec;
  end;

var
  fmZipList: TfmZipList;

implementation

uses ZipIn;

{$R *.dfm}

procedure TfmZipList.acSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'SELECT * FROM B2BZIPCODE ';
  sCondi := ' Where ';
  Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + 'ZIPCODE like '''+Trim(edFind.Text)+'%''';
      sCondi := sCondi ;
    end;
    2 : begin
      sCondi := sCondi + 'SIDO like '''+Trim(edFind.Text)+'%''';
      sCondi := sCondi;
    end;
    3 : begin
      sCondi := sCondi + 'GUGUN like '''+Trim(edFind.Text)+'%''';
      sCondi := sCondi;
    end;
    4 : begin
      sCondi := sCondi + 'DONG like '''+Trim(edFind.Text)+'%''';
      sCondi := sCondi;
    end;
    else begin
      sCondi := '';
      sCondi := sCondi;
    end;
  end;
  With qyZip do
  begin
    close;
    SQL.Text := sSql + sCondi;
    Open;
  end;
END;

procedure TfmZipList.acInsertExecute(Sender: TObject);
begin
  inherited;
  qyZip.Insert;
  fmZipIn := TfmZipIn.Create(Application);
  fmZipIn.ShowModal;
end;

procedure TfmZipList.acModifyExecute(Sender: TObject);
begin
  inherited;
  qyZip.Edit;
  fmZipIn := TfmZipIn.Create(Application);
  fmZipIn.ShowModal;
end;

procedure TfmZipList.acDeleteExecute(Sender: TObject);
begin
  inherited;
  if (qyZip.Active) and (qyZip.RecordCount > 0) then begin
    if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
      try
        qyZip.Delete;
        qyZip.ApplyUpdates;
      except
        MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
        qyZip.CancelUpdates;
      end;
    end;
  end;

end;

procedure TfmZipList.acPrintExecute(Sender: TObject);
begin
  inherited;
  MessageDlg('출력물 준비중입니다.',mtConfirmation,[mbOk],0);

end;

procedure TfmZipList.acCloseExecute(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfmZipList.dgListDblClick(Sender: TObject);
var i : integer;
begin
  inherited;//mdiChild일때 처리 구문이 들어 있다.
  if (FormStyle = fsNormal) then begin
    for i := 0 to (fMetaRec.stField.Count -1) do begin
      fMetaRec.stResult.add(qyZip.FieldByName(fMetaRec.stField.Strings[i]).AsString);
    end;
    ModalResult := mrOk;
  end;
end;

procedure TfmZipList.FormCreate(Sender: TObject);
begin
  inherited;
  fMetaRec.stField := TStringList.Create;
  fMetaRec.stResult := TStringList.Create;

end;

end.
