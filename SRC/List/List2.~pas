unit List2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, Grids, DBGrids, ExtCtrls, StdCtrls, ComCtrls,
  ActnList, ToolWin, ImgList;
type
  TmetaRec = record
    stField : TStringList;
    stResult : TStringList;
  end;

type
  TfmList2 = class(TForm)
    ds: TDataSource;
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
    acSearch: TAction;
    ToolBar2: TToolBar;
    ToolButton4: TToolButton;
    pnFind: TPanel;
    edFind: TEdit;
    cbFind: TComboBox;
    imgBtn2: TImageList;
    ToolButton6: TToolButton;
    acClose: TAction;
    Panel2: TPanel;
    pcMain: TPageControl;
    TS1: TTabSheet;
    dgList: TDBGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acCloseExecute(Sender: TObject);
    procedure dgListDblClick(Sender: TObject);
    procedure dgListKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edFindKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmList2: TfmList2;

implementation

{$R *.dfm}

procedure TfmList2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfmList2.acCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmList2.dgListDblClick(Sender: TObject);
begin
  if FormStyle = fsMdiChild then begin
    acModify.Execute;
  end;
end;

procedure TfmList2.dgListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Case Key of
    VK_RETURN : begin
      dgList.OnDblClick(Sender);
    end;
  end;

end;

procedure TfmList2.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfmList2.edFindKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Case Key of
    VK_RETURN : begin
      if (Sender is TWINCONTROL) then begin
        acSearch.Execute;
        Key := 0;
      end;
    end;
  end;
end;

end.
