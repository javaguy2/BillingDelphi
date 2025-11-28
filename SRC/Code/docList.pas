unit docList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List, DBTables, DB, ImgList, ActnList, StdCtrls, ComCtrls,
  ToolWin, ExtCtrls, Grids, DBGrids;

type
  TfmDocList = class(TfmList)
    dgDocList: TDBGrid;
    qyKind: TQuery;
    updKind: TUpdateSQL;
    dsList: TDataSource;
    qyList: TQuery;
    updList: TUpdateSQL;
    qyKindSCODE: TStringField;
    qyKindSDESC: TStringField;
    qyListSCODE: TStringField;
    qyListSDOCNAME: TStringField;
    procedure acSearchExecute(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDocList: TfmDocList;

implementation

uses docKindIn, docListIn;

{$R *.dfm}

procedure TfmDocList.acSearchExecute(Sender: TObject);
Var sSql,sCondi,sKind : String;
begin
  sSql := 'SELECT * FROM B2BDOCKIND ';
  Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + ' AND SCODE like '''+Trim(edFind.Text)+'%''';
    end;
    2 : begin
      sCondi := sCondi + ' AND SDESC like ''%'+Trim(edFind.Text)+'%''';
    end;
  end;
  With qyKind do
  begin
  	if (Active) then begin
    	sKind := qyKind.FieldValues['SCODE'];
    end;
    close;
    SQL.Text := sSql + sCondi + ' order by SCODE';
    Open;
    if (sKind > '') then begin
    	Locate('SCODE',sKind, [loCaseInsensitive]);
    end;
  end;
  qyList.Close;
  qyList.Open;
end;

procedure TfmDocList.FormActivate(Sender: TObject);
begin
  inherited;
  cbFind.ItemIndex := 0;
  edFind.SetFocus;

end;

procedure TfmDocList.FormCreate(Sender: TObject);
begin
  inherited;
  acSearch.Execute;
end;

procedure TfmDocList.acInsertExecute(Sender: TObject);
begin
  inherited;
  if (fmDocList.ActiveControl = dgList) then begin
    fmDocKindIn := TfmDocKindIn.Create(Application);
    qyKind.Insert;
    fmDocKindIn.ShowModal;
  end else if(fmDocList.ActiveControl =  dgDocList) then begin
    fmDocListIn := TfmDocListIn.Create(Application);
    qyList.Insert;
    qyList.FieldValues['SCODE'] := qyKind.FieldValues['SCODE'];
    fmDocListIn.ShowModal;
  end else begin
  	ShowMessage('추가할려고 하는 그리드를 먼저 선택하세요');
    Exit;
  end;
  acSearchExecute(sender);
end;

procedure TfmDocList.acModifyExecute(Sender: TObject);
begin
  inherited;
  if (fmDocList.ActiveControl = dgList) then begin
    fmDocKindIn := TfmDocKindIn.Create(Application);
    qyKind.Edit;
    fmDocKindIn.ShowModal;
  end else if(fmDocList.ActiveControl =  dgDocList) then begin
    fmDocListIn := TfmDocListIn.Create(Application);
    qyList.Edit;
    fmDocListIn.ShowModal;
  end else begin
  	ShowMessage('수정할려고 하는 그리드를 먼저 선택하세요');
    Exit;
  end;
  acSearchExecute(sender);
end;

procedure TfmDocList.acDeleteExecute(Sender: TObject);
begin
  inherited;
  if (fmDocList.ActiveControl = dgList) then begin
  	if (MessageDlg(qyKind.FieldValues['SDESC']+'분류를 정말로 삭제하시겠습니까?',mtConfirmation,mbOKCancel,0)=mrOK) then begin
      qyKind.Delete;
      qyKind.ApplyUpdates;
      Exit;
    end;
  end else if(fmDocList.ActiveControl =  dgDocList) then begin
  	if (MessageDlg(qyList.FieldValues['SDOCNAME']+'문서를 정말로 삭제하시겠습니까?',mtConfirmation,mbOKCancel,0)=mrOK) then begin
      qyList.Delete;
      qyList.ApplyUpdates;
    end;
  end else begin
  	ShowMessage('삭제할려고 하는 그리드를 먼저 선택하세요');
    Exit;
  end;
  acSearchExecute(sender);

end;

end.
