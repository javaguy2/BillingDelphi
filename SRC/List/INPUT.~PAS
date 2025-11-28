unit input;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls,DBCtrls;

type
  TfmInput = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    acList: TActionList;
    acCancel: TAction;
    asSave: TAction;
    imgBtn: TImageList;
    acSearch: TAction;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormOnUEnter(Sender: TObject);
    procedure FormOnUExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmInput: TfmInput;

implementation

{$R *.dfm}
procedure TfmInput.FormOnUEnter(Sender: TObject);
begin
  if (Sender is TDBEdit) then begin
    TDBEDit(Sender).Color :=$00BBE2FD;
  end;

end;
procedure TfmInput.FormOnUExit(Sender: TObject);
begin
  if (Sender is TDBEdit) then begin
    TDBEDit(Sender).Color :=clWindow;
  end;

end;

procedure TfmInput.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Case Key of
    VK_RETURN : begin
      if (Sender is TWINCONTROL) then begin
        SelectNext(ActiveControl As TWINCONTROL, true, true);
        Key := 0;
      end;
    end;
    VK_DOWN : begin
      if (Sender is TWINCONTROL) then begin
        SelectNext(ActiveControl As TWINCONTROL, true, true);
        Key := 0;
      end;
    end;
    VK_UP : begin
      if (Sender is TWINCONTROL) then begin
        SelectNext(ActiveControl As TWINCONTROL, false, true);
        Key := 0;
      end;
    end;
  end;
end;

procedure TfmInput.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
