unit OrderDetIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls,DB, Grids, DBGrids, DBTables;

type
  TfmOrdDetIn = class(TfmInput)
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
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
    DBRadioGroup1: TDBRadioGroup;
    qyTmp: TQuery;
    DBGrid1: TDBGrid;
    qyTpA: TQuery;
    dsTpA: TDataSource;
    qyTpAPRJCODE: TStringField;
    qyTpATPCODE: TStringField;
    qyTpASERIALNO: TFloatField;
    qyTpANQTY: TFloatField;
    qyTpAAPP_AMOUNT: TFloatField;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOrdDetIn: TfmOrdDetIn;

implementation
uses order,BillingUtil, MAIN;
{$R *.dfm}

procedure TfmOrdDetIn.asSaveExecute(Sender: TObject);
var sTmp,sAPPDATE : String;
    nKey1, nKey2 : integer;
begin
    try
      UStartTransaction;
      sAPPDATE := fmOrder.qyOrder.FieldValues['APP_DATE'];
      nKey1 := fmOrder.qyOrder.FieldValues['SerialNo1'];
      nKey2 := fmOrder.qyOrder.FieldValues['SerialNo2'];
      if (fmOrder.qyDet.state = dsInsert) then begin
        //일련번호 가져오기
        fmOrder.qyDet.FieldValues['SERIALNO'] := UGetOrdDetNKey(qyTmp,sAPPDATE,[nKey1,nKey2]);
      end;
      fmOrder.qyDet.Post;
      fmOrder.qyDet.ApplyUpdates;
      sTmp := 'SELECT SUM(ITEM_CNT) ITEM_CNT , SUM(A.SUP_AMOUNT) SUP_AMOUNT, SUM(A.VAT_AMOUNT) VAT_AMOUNT,'
            + ' SUM(A.TAX_AMOUNT) TAX_AMOUNT FROM B2BORDER_DET A'
            + ' WHERE A.APP_DATE=:APP_DATE AND A.SerialNo1 = :SerialNo1 and A.SerialNo2 = :SerialNo2';
      UOpenSql(qyTmp,sTmp,[sAPPDATE,nKey1,nKey2]);
      sTmp := 'UPDATE B2BORDER_LIST '
            + ' SET ITEM_CNT =:P1, SUP_AMOUNT=:P2, VAT_AMOUNT =:P3, TAX_AMOUNT=:P4'
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UExecSql(fmOrder.qyTmp,sTmp,[ qyTmp.FieldByName('ITEM_CNT').AsFloat,
                                    qyTmp.FieldByName('SUP_AMOUNT').AsFloat,
                                    qyTmp.FieldByName('VAT_AMOUNT').AsFloat,
                                    qyTmp.FieldByName('TAX_AMOUNT').AsFloat,
                                    sAPPDATE,nKey1,nKey2]);
      sTmp := 'UPDATE B2BORDER_LIST '
            + ' SET TOTAL_AMOUNT=:P0'
            + ' WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo2 = :SerialNo2';
      UExecSql(qyTmp,sTmp,[ qyTmp.FieldByName('TAX_AMOUNT').AsFloat+fmOrder.qyOrder.FieldByName('DLY_AMOUNT').AsFloat,
                            sAPPDATE,nKey1,nKey2]);
      UCommit;
    except
      fmOrder.qyDet.CancelUpdates;
      URollback;
      MessageDlg('코드가 중복되어 저장할 수 없습니다.',mtConfirmation,[mbOK],0);
    end;
    fmOrder.qyDet.CommitUpdates;
  Close;
end;

procedure TfmOrdDetIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
      fmOrder.qyDet.Cancel;
  except
    fmOrder.qyDet.CancelUpdates;
  end;
  Close;

end;

procedure TfmOrdDetIn.DBEdit3Exit(Sender: TObject);
Var nCnt : Extended;
    sSql : String;
begin
  if (Sender = deItemCnt) then begin
    with fmOrder do begin
      if (qyDet.State = dsInsert) then begin
        if (qyDet.FieldValues['DIVI']<'3') then begin
          nCnt := qyOrder.FieldValues['ITEM_CNT']+qyDet.FieldValues['Item_CNT'];
          sSql := 'SELECT * FROM B2BTP_AMOUNT'
                + ' WHERE PRJCODE=:TP_PRJCODE AND TPCODE=:TP_TPCODE AND NQTY > :NQTY1 AND NQTY <= :NQTY2 '
                + ' ORDER BY SERIALNO';
          UOpenSql(qyTmp,sSql,[qyOrder.FieldValues['TP_PRJCODE'],qyOrder.FieldValues['TP_TPCODE'],
                   qyOrder.FieldValues['ITEM_CNT'],nCNT]);
          if (qyTmp.RecordCount > 0) then begin
            if (nCnt > qyTmp.FieldValues['NQTY']) then begin
              if (MessageDlg('수량이 코드에 등록된 수량 범위 보다 큽니다.'+#13+'수량 범위 만큼 값을 수정할까요?',
               mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin
                fmOrder.qyDet.FieldValues['BASIC_AMOUNT'] := qyTmp.FieldValues['APP_AMOUNT'];
                fmOrder.qyDet.FieldValues['ITEM_CNT'] :=qyTmp.FieldValues['NQTY'];
              end;
            end else if (qyTmp.RecordCount > 0) and (nCnt = qyTmp.FieldValues['NQTY']) then begin
              fmOrder.qyDet.FieldValues['BASIC_AMOUNT'] := qyTmp.FieldValues['APP_AMOUNT'];
            end;
          end else begin
            sSql := 'SELECT * FROM B2BTP_AMOUNT'
                  + ' WHERE PRJCODE=:TP_PRJCODE AND TPCODE=:TP_TPCODE AND NQTY > :NQTY1'
                  + ' ORDER BY NQTY';
            UOpenSql(qyTmp,sSql,[qyOrder.FieldValues['TP_PRJCODE'],qyOrder.FieldValues['TP_TPCODE'],
                     qyOrder.FieldValues['ITEM_CNT']]);
            if (qyTmp.RecordCount > 0) then begin
              fmOrder.qyDet.FieldValues['BASIC_AMOUNT'] := qyTmp.FieldValues['APP_AMOUNT'];
            end;
          end;
          qyTmp.close;
        end; //if (qyDet.FieldValues['DIVI']<'3') then begin
      end;
    end;
  end else if (Sender = deBasicAmount) then begin
      With fmOrder.qyDet do begin
        if (FieldByName('DIVI').AsString ='1') then begin
          FieldByName('SUP_Amount').AsFloat := FieldByName('Item_CNT').AsFloat * FieldByName('Basic_Amount').AsFloat;
          FieldByName('VAT_Amount').AsFloat := FieldByName('SUP_Amount').AsFloat * 0.1;
          FieldByName('TAX_Amount').AsFloat := FieldByName('Sup_Amount').AsFloat + FieldByName('VAT_Amount').AsFloat;
        end else if (FieldByName('DIVI').AsString ='2') then begin
          FieldByName('SUP_Amount').AsFloat := trunc(FieldByName('Item_CNT').AsFloat / 1024) * FieldByName('Basic_Amount').AsFloat;
          FieldByName('VAT_Amount').AsFloat := FieldByName('SUP_Amount').AsFloat * 0.1;
          FieldByName('TAX_Amount').AsFloat := FieldByName('Sup_Amount').AsFloat + FieldByName('VAT_Amount').AsFloat;
        end else begin
          if (FieldByName('ITEM_CNT').AsFloat=0) then
            nCnt := 1
          else
            nCnt :=  FieldByName('ITEM_CNT').AsFloat;
          if ( FieldByName('Basic_Amount').AsFloat > 0 ) then
            FieldByName('SUP_Amount').AsFloat := nCnt * FieldByName('Basic_Amount').AsFloat;
          FieldByName('VAT_Amount').AsFloat := FieldByName('SUP_Amount').AsFloat * 0.1;
          FieldByName('TAX_Amount').AsFloat := FieldByName('Sup_Amount').AsFloat + FieldByName('VAT_Amount').AsFloat;
        end;
      end;
  end else if (Sender = deSupAmount) then begin
      With fmOrder.qyDet do begin
          FieldByName('VAT_Amount').AsFloat := FieldByName('SUP_Amount').AsFloat * 0.1;
          FieldByName('TAX_Amount').AsFloat := FieldByName('Sup_Amount').AsFloat + FieldByName('VAT_Amount').AsFloat;
      end;
  end;
  FormOnUExit(Sender);

end;

end.
