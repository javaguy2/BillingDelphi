unit TaxDivi;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, StdCtrls, ExtCtrls, ImgList, ActnList, ComCtrls, ToolWin,DB;

type
  TfmTaxDivi = class(TfmInput)
    rgDivi: TRadioGroup;
    rgRange: TRadioGroup;
    procedure acCancelExecute(Sender: TObject);
    procedure asSaveExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTaxDivi: TfmTaxDivi;

implementation
uses taxList,BillingUtil, DBTables;
{$R *.dfm}

procedure TfmTaxDivi.acCancelExecute(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfmTaxDivi.asSaveExecute(Sender: TObject);
var bm :TBookMark;
  function setField(nDivi:Integer):String;
  begin
    Result :='';
    case (nDivi) of
      0 : Result :='10';//영수
      1 : Result :='20';//청구
      2 : Result :='30';//결재
      3 : Result :='40';//보류
    end;
  end;
begin
  inherited;
  with fmTax.qyTax do begin
    bm := GetBookmark;
    DisableControls;
    try
      try
        UStartTransaction;
        Case (rgRange.ItemIndex ) of
          0 : begin
            Edit;
            FieldValues['TAX_DIVI'] := setField(rgDivi.ItemIndex);
            Post;
          end;
          1 : begin
            First;
            while (not eof) do begin
              Edit;
              FieldValues['TAX_DIVI'] := setField(rgDivi.ItemIndex);
              Post;
              Next;
            end;
          end;
        end;
        ApplyUpdates;
        UCommit;
      except
        MessageDlg('작업중 오류가 발생하여 적용하지 못했습니다.'+#13+'다시 작업하여 주십시오',mtConfirmation,[mbOk],0);
        URollback;
      end;
    finally
      CommitUpdates;
      GotoBookmark(bm);
      FreeBookmark(bm);
      EnableControls;
    end;
  end;
  Close;
end;

end.
