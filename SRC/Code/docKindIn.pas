unit docKindIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, INPUT, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls;

type
  TfmDocKindIn = class(TfmInput)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDocKindIn: TfmDocKindIn;

implementation
uses docList,billingUtil;
{$R *.dfm}

procedure TfmDocKindIn.asSaveExecute(Sender: TObject);
begin
  inherited;
  with fmDocList.qyKind do begin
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

procedure TfmDocKindIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  with fmDocList.qyKind do begin
    try
      Cancel;
    except
      CancelUpdates;
    end;
  end;
  Close;
end;

end.
