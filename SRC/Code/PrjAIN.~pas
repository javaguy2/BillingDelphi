unit PrjAIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, DB,
  DBTables, StdCtrls, Mask, DBCtrls;

type
  TfmPrjAIN = class(TfmInput)
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    qyTmp: TQuery;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrjAIN: TfmPrjAIN;

implementation
uses prjList, BillingUtil;
{$R *.dfm}

procedure TfmPrjAIN.asSaveExecute(Sender: TObject);
var sTmp : String;
begin
  UStartTransaction;
  with fmPrjList.qyAmount do begin
    try
      if (state = dsInsert) then begin
        sTmp :='SELECT MAX(SERIALNO) SERIALNO FROM B2BPRJ_AMOUNT WHERE PRJCODE=:PRJCODE';
        UOpenSql(qyTmp,sTmp,[FieldValues['PRJCODE']]);
        if (qyTmp.FieldValues['SERIALNO']=null ) then begin
          FieldValues['SERIALNO'] := 1;
        end else begin
          FieldValues['SERIALNO'] := qyTmp.FieldValues['SERIALNO']+1;
        end;
      end;
      Post;
      ApplyUpdates;
      UCommit;
    except
      CancelUpdates;
      MessageDlg('데이타를 저장 중 오류가 발생했습니다.'+#13+'다시 입력하여 주세요',mtConfirmation,[mbOK],0);
      URollback;
    end;
    CommitUpdates;
  end;
  Close;

end;

procedure TfmPrjAIN.acCancelExecute(Sender: TObject);
begin
  inherited;
  UStartTransaction;
  try
    fmPrjList.qyAmount.Cancel;
    UCommit;
  except
    fmPRjList.qyAmount.CancelUpdates;
    URollback;
  end;
  fmPRjList.qyAmount.CommitUpdates;
  Close;

end;

end.
