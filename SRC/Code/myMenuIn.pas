unit myMenuIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls;

type
  TfmMenuIn = class(TfmInput)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    procedure DBEdit1Enter(Sender: TObject);
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure DBEdit1Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmMenuIn: TfmMenuIn;

implementation

{$R *.dfm}
uses myMenu;
procedure TfmMenuIn.DBEdit1Enter(Sender: TObject);
begin
  inherited;
  if (Sender is TDBEdit) then begin
    TDBEdit(Sender).Color :=$00BBE2FD;
  end;

end;

procedure TfmMenuIn.asSaveExecute(Sender: TObject);
begin
  inherited;
  try
    fmMenu.qyMenu.Post;
    fmMenu.qyMenu.ApplyUpdates;
  except
    MessageDlg('코드가 중복되어 저장할 수 없습니다.',mtConfirmation,[mbOK],0);
    fmMenu.qyMenu.CancelUpdates;
  end;
  Close;

end;

procedure TfmMenuIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
      fmMenu.qyMenu.Cancel;
  except
    fmMenu.qyMenu.CancelUpdates;
  end;
  Close;

end;

procedure TfmMenuIn.DBEdit1Exit(Sender: TObject);
begin
  inherited;
  if (Sender is TDBEdit) then
    TDBEDIT(Sender).Color :=clWindow;
end;

end.
