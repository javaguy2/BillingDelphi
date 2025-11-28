unit PrjIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, DB, StdCtrls, Mask, DBCtrls, ImgList, ActnList, ComCtrls,
  ToolWin, ExtCtrls;

type
  TfmPrjIn = class(TfmInput)
    Label1: TLabel;
    dePrjCode: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit4: TDBEdit;
    Label4: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBRadioGroup1: TDBRadioGroup;
    Label5: TLabel;
    Label7: TLabel;
    DBEdit3: TDBEdit;
    DBEdit6: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    edLastPrjCode: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    DBEdit1: TDBEdit;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure dePrjCodeExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrjIn: TfmPrjIn;

implementation
uses prjList,BillingUtil, DBTables;
{$R *.dfm}

procedure TfmPrjIn.asSaveExecute(Sender: TObject);
begin
  inherited;
  with fmPrjList.qyPRJ do begin
    UStartTransaction;
    try
      Post;
      ApplyUpdates;
      UCommit;
    except
      CancelUpdates;
     MessageDlg('코드가 중복되어 저장할 수 없습니다.',mtConfirmation,[mbOK],0);
     URollback;
   end;
   CommitUpdates;
  end;
  Close;
end;


procedure TfmPrjIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
    fmPrjList.qyPRJ.Cancel;
  except
    fmPrjList.qyPRJ.CancelUpdates;
  end;
  Close;

end;

procedure TfmPrjIn.dePrjCodeExit(Sender: TObject);
var i : integer;
    sTmp : String;
begin
  inherited;
  sTmp := '';
  for i := 4-Length(dePrjCode.Text)  downto 1 do begin
    sTmp :='0'+sTmp;
  end;
  dePrjCode.Text := sTmp+dePrjCode.Text;

end;

end.
