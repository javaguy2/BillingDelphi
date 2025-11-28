unit docListIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, INPUT, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls;

type
  TfmDocListIn = class(TfmInput)
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDocListIn: TfmDocListIn;

implementation
uses docList,billingUtil;
{$R *.dfm}

procedure TfmDocListIn.asSaveExecute(Sender: TObject);
begin
  inherited;
  with fmDocList.qyList do begin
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

procedure TfmDocListIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  with fmDocList.qyList do begin
    try
      Cancel;
    except
      CancelUpdates;
    end;
  end;
  Close;

end;

end.
