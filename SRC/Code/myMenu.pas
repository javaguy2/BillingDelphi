unit myMenu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGrids, ExtCtrls, StdCtrls, ComCtrls,
  ActnList, ToolWin, ImgList;

type
  TfmMenu = class(TForm)
    dsMenu: TDataSource;
    dgList: TDBGrid;
    acList: TActionList;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    acInsert: TAction;
    acModify: TAction;
    acDelete: TAction;
    acPrint: TAction;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton5: TToolButton;
    imgBtn: TImageList;
    acSearch: TAction;
    ToolBar2: TToolBar;
    ToolButton4: TToolButton;
    updMenu: TUpdateSQL;
    qyMenu: TQuery;
    pnFind: TPanel;
    edFind: TEdit;
    cbFind: TComboBox;
    qyMenuITEMCODE: TStringField;
    qyMenuITEMNAME: TStringField;
    procedure acSearchExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmMenu: TfmMenu;

implementation
uses main, myMenuIn;
{$R *.dfm}

procedure TfmMenu.acSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'Select * from B2BMenu';
  sCondi := ' Where ';
  Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + 'ItemCode like '''+Trim(edFind.Text)+'%''';
    end;
    2 : begin
      sCondi := sCondi + 'ItemCode like '''+Trim(edFind.Text)+'%''';
    end;
    else begin
      sCondi := '';
    end;
  end;
  With qyMenu do
  begin
    close;
    SQL.Text := sSql + sCondi;
    Open;
  end;
end;

procedure TfmMenu.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfmMenu.acInsertExecute(Sender: TObject);
begin
  qyMenu.Insert;
  fmMenuIn := TfmMenuIn.Create(self);
  fmMenuIn.ShowModal;
end;

procedure TfmMenu.acModifyExecute(Sender: TObject);
begin
  qyMenu.Edit;
  fmMenuIn := TfmMenuIn.Create(self);
  fmMenuIn.ShowModal;
end;

procedure TfmMenu.acPrintExecute(Sender: TObject);
begin
  ShowMessage('출력하기 기능은 준비되지 않았슴');
end;

procedure TfmMenu.acDeleteExecute(Sender: TObject);
begin
  if (qyMenu.Active ) and (qyMenu.RecordCount > 0) then begin
    if MessageDlg('현재의 자료를 정말로 지우시겠습니가?',
      mtWarning, [mbYes, mbNo], 0) = mrYes then begin
      try
        qyMenu.Delete;
        qyMenu.ApplyUpdates;
      except
        MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
        qyMenu.CancelUpdates;
      end;
    end;
  end;
end;

procedure TfmMenu.FormCreate(Sender: TObject);
begin
  acSearch.Execute;
end;

end.
