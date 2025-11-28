unit TaxDetIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls,DB, Grids, DBGrids, DBTables;

type
  TfmTaxDetIn = class(TfmInput)
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    deItemCnt: TDBEdit;
    Label8: TLabel;
    deBasicAmount: TDBEdit;
    Label9: TLabel;
    deSupAmount: TDBEdit;
    Label10: TLabel;
    deVatAmount: TDBEdit;
    Label11: TLabel;
    deTaxAmount: TDBEdit;
    qyTmp: TQuery;
    Label1: TLabel;
    deMakeDate: TDBEdit;
    dtpMake: TDateTimePicker;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure dtpMakeChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTaxDetIn: TfmTaxDetIn;

implementation
uses BillingUtil, MAIN, taxlist;
{$R *.dfm}

procedure TfmTaxDetIn.asSaveExecute(Sender: TObject);
var sSql : String;
    sAPPDATE : String;
    nKey1, nKey2 : integer;
begin
  inherited;
  with fmTax do begin
    UStartTransaction;
    try
      sAPPDATE := fmTax.qyTax.FieldValues['APP_DATE'];
      nKey1 := fmTax.qyTax.FieldValues['SerialNo1'];
      nKey2 := fmTax.qyTax.FieldValues['SerialNo2'];
      if (qyDet.state = dsInsert) then begin
        sSql :='SELECT MAX(SERIALNO) SERIALNO FROM B2BTAX_DET WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
        UOpenSql(qyTmp,sSql,[sAPPDATE,nKey1,nKey2]);
        if (qyTmp.FieldValues['SERIALNO'] = null ) then begin
          qyDet.FieldValues['SERIALNO'] := 1;
        end else begin
          qyDet.FieldValues['SERIALNO'] := qyTmp.FieldValues['SERIALNO']+1;
        end;
      end;
      qyDet.Post;
      qyDet.ApplyUpdates;
      sSql := 'SELECT SUM(ITEM_CNT) ITEM_CNT, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
            + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BTAX_DET '
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UOpenSql(qyTmp,sSql,[sAPPDATE,nKey1,nKey2]);
      sSql := 'UPDATE B2BTAX_LIST '
            + ' SET ITEM_CNT =:P1, SUP_AMOUNT=:P2, VAT_AMOUNT =:P3, TAX_AMOUNT=:P4, TOTAL_AMOUNT=:P5'
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UExecSql(qyTmp,sSql,[ qyTmp.FieldByName('ITEM_CNT').AsFloat,qyTmp.FieldByName('SUP_AMOUNT').AsFloat,
                            qyTmp.FieldByName('VAT_AMOUNT').AsFloat,qyTmp.FieldByName('TAX_AMOUNT').AsFloat,
                            qyTmp.FieldByName('TAX_AMOUNT').AsFloat,sAPPDATE,nKey1,nKey2]);
      UCommit;
    except
      qyDet.CancelUpdates;
      URollback;
      MessageDlg('코드가 중복되어 저장할 수 없습니다.',mtConfirmation,[mbOK],0);
    end;
    qyDet.CommitUpdates;
  end;
  Close;
end;

procedure TfmTaxDetIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
      fmTax.qyDet.Cancel;
  except
    fmTax.qyDet.CancelUpdates;
  end;
  Close;

end;

procedure TfmTaxDetIn.DBEdit3Exit(Sender: TObject);
begin
  if (Sender = deItemCnt) then begin
  end else if (Sender = deBasicAmount) then begin
      With fmTax.qyDet do begin
        FieldByName('SUP_Amount').AsFloat := FieldByName('Item_CNT').AsFloat * FieldByName('Basic_Amount').AsFloat;
        FieldByName('VAT_Amount').AsFloat := FieldByName('SUP_Amount').AsFloat * 0.1;
        FieldByName('TAX_Amount').AsFloat := FieldByName('Sup_Amount').AsFloat + FieldByName('VAT_Amount').AsFloat;
      end;
  end else if (Sender = deSUPAmount) then begin
      With fmTax.qyDet do begin
        FieldByName('VAT_Amount').AsFloat := FieldByName('SUP_Amount').AsFloat * 0.1;
        FieldByName('TAX_Amount').AsFloat := FieldByName('Sup_Amount').AsFloat + FieldByName('VAT_Amount').AsFloat;
      end;
  end;
  FormOnUExit(Sender);

end;

procedure TfmTaxDetIn.dtpMakeChange(Sender: TObject);
begin
  inherited;
  deMakeDate.Text := FormatDateTime('yyyy/mm/dd',dtpMake.Date);

end;

end.
