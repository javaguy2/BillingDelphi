unit ZipIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, StdCtrls, Mask, DBCtrls, ImgList, ActnList, ComCtrls,
  ToolWin, ExtCtrls;

type
  TfmZipIn = class(TfmInput)
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmZipIn: TfmZipIn;

implementation
 uses ZipList;
{$R *.dfm}

procedure TfmZipIn.asSaveExecute(Sender: TObject);
begin
  inherited;
  with fmZipList do begin
    try
      qyTmp.close;
      qyTmp.SQL.Text := 'SELECT MAX(NSEQ) NSEQ FROM B2BZIPCODE';
      qyTmp.Open;
      qyZip.FieldByName('NSEQ').AsInteger := qyTmp.FieldByName('NSEQ').AsInteger + 1;
      qyZip.Post;
      qyZip.ApplyUpdates;
    except
      qyZip.CancelUpdates;
     MessageDlg('코드가 중복되어 저장할 수 없습니다.',mtConfirmation,[mbOK],0);
   end;
   qyTmp.Close;
  end;
  Close;

end;

procedure TfmZipIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
      fmZipList.qyZip.Cancel;
  except
    fmZipList.qyZip.CancelUpdates;
  end;
  Close;

end;

end.
