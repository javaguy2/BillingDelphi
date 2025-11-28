unit TpAIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, StdCtrls, Mask, DBCtrls, ImgList, ActnList, ComCtrls,
  ToolWin, ExtCtrls, DB, DBTables;

type
  TfmTpAIn = class(TfmInput)
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    qyTmp: TQuery;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTpAIn: TfmTpAIn;

implementation
uses TpList,BillingUtil;
{$R *.dfm}

procedure TfmTpAIn.asSaveExecute(Sender: TObject);
var sTmp : String;
begin
  with fmTpList.qyTpAmount do begin
    try
      if (state = dsInsert) then begin
        sTmp :='SELECT SERIALNO SERIALNO FROM B2BTP_AMOUNT WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE AND SERIALNO=:SERIALNO';
        UOpenSql(qyTmp,sTmp,[FieldValues['PRJCODE'],FieldValues['TPCODE'],FieldValues['SERIALNO']]);
        if (qyTmp.RecordCount > 0 ) then begin
          MessageDlg('이미 입력된 코드 입니다. 일련번호를 바꾸어서 저장하세요',mtConfirmation,[mbOK],0);
          Exit
        end;
      end;
      Post;
      ApplyUpdates;
    except
      CancelUpdates;
      MessageDlg('데이타를 저장 중 오류가 발생했습니다.'+#13+'다시 입력하여 주세요',mtConfirmation,[mbOK],0);
    end;
  end;
  Close;

end;

procedure TfmTpAIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
    fmTpList.qyTpAmount.Cancel;
  except
    fmTpList.qyTpAmount.CancelUpdates;
  end;
  Close;

end;

end.
