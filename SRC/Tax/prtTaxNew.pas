unit prtTaxNew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, DBTables,MaskUtils;

type
  TfmPrtTaxNew = class(TForm)
    qrTax: TQuickRep;
    DetailBand1: TQRBand;
    qyTp: TQuery;
    subDet: TQRSubDetail;
    qrMakDay: TQRDBText;
    qlItem: TQRDBText;
    qlSize: TQRDBText;
    qlQty: TQRDBText;
    qlDanga: TQRDBText;
    qySupAmount: TQRDBText;
    qlVat: TQRDBText;
    qlBigo: TQRDBText;
    qgHeader: TQRGroup;
    RegNo: TQRDBText;
    TpName: TQRDBText;
    Address: TQRDBText;
    qlYear: TQRLabel;
    qlMon: TQRLabel;
    qlDay: TQRLabel;
    blank: TQRLabel;
    Std11: TQRLabel;
    Std10: TQRLabel;
    Std9: TQRLabel;
    Std8: TQRLabel;
    Std7: TQRLabel;
    Std6: TQRLabel;
    Std5: TQRLabel;
    Std4: TQRLabel;
    Std3: TQRLabel;
    Std2: TQRLabel;
    Std1: TQRLabel;
    Tax10: TQRLabel;
    Tax9: TQRLabel;
    Tax8: TQRLabel;
    Tax7: TQRLabel;
    Tax6: TQRLabel;
    Tax5: TQRLabel;
    Tax4: TQRLabel;
    Tax3: TQRLabel;
    Tax2: TQRLabel;
    Tax1: TQRLabel;
    rtUptae: TQRRichText;
    rtJongMok: TQRRichText;
    Tp_RegNo10: TQRLabel;
    Tp_Address: TQRDBText;
    rtTp_Uptae: TQRRichText;
    rtTp_JongMok: TQRRichText;
    Key22: TQRLabel;
    Key21: TQRLabel;
    Key14: TQRLabel;
    Key13: TQRLabel;
    Key12: TQRLabel;
    Key11: TQRLabel;
    BossName: TQRDBText;
    Tp_BossName: TQRDBText;
    rtBigo: TQRRichText;
    qyTax: TQuery;
    qyDet: TQuery;
    dsTax: TDataSource;
    qgFooter: TQRBand;
    qlTotal: TQRLabel;
    qlTPNAME: TQRLabel;
    Tp_RegNo9: TQRLabel;
    Tp_RegNo8: TQRLabel;
    Tp_RegNo7: TQRLabel;
    Tp_RegNo6: TQRLabel;
    Tp_RegNo5: TQRLabel;
    Tp_RegNo4: TQRLabel;
    Tp_RegNo3: TQRLabel;
    Tp_RegNo1: TQRLabel;
    Tp_RegNo2: TQRLabel;
    qsDivi: TQRShape;
    procedure subDetNeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure subDetAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure qrMakDayPrint(sender: TObject; var Value: String);
    procedure qrTaxNeedData(Sender: TObject; var MoreData: Boolean);
    procedure qrTaxBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure qgFooterBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qgHeaderBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure RegNoPrint(sender: TObject; var Value: String);
    procedure qlItemPrint(sender: TObject; var Value: String);
    procedure qlQtyPrint(sender: TObject; var Value: String);
    procedure qlTotalAmountPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    nLoop,nSubLoop : Integer;
  public
    { Public declarations }
  end;

var
  fmPrtTaxNew: TfmPrtTaxNew;

implementation
uses BillingUtil;
{$R *.dfm}

procedure TfmPrtTaxNew.subDetNeedData(Sender: TObject; var MoreData: Boolean);
begin
  MoreData := false;
  if (not qyDet.Eof) or (nSubLoop <= 3) then begin
    MoreData := true;
    nSubLoop := nSubLoop + 1;
  end;
end;

procedure TfmPrtTaxNew.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  nSubLoop := 0;
  qyDet.first;
end;

procedure TfmPrtTaxNew.subDetAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  qyDet.Next;
end;

procedure TfmPrtTaxNew.qrMakDayPrint(sender: TObject; var Value: String);
begin
  if (qyDet.Eof) then
    Value := ''
  else
    Value := Copy(Value,6,2)+' '+Copy(Value,9,2);
end;

procedure TfmPrtTaxNew.qrTaxNeedData(Sender: TObject; var MoreData: Boolean);
begin
  MoreData := false;
  if(not qyTax.Eof) and (nLoop < 2) then begin
    nLoop := nLoop + 1;
    MoreData := true;
  end;
end;

procedure TfmPrtTaxNew.qrTaxBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var sSql : String;
begin
  qyTax.First;
  nLoop := 0;
  sSQL := 'SELECT * FROM B2BTP WHERE PRJCODE=:B2B_PRJCODE AND TPCODE=:B2B_TPCODE ORDER BY TPCODE';
  UOpenSql(qyTp,sSql,[qyTax.FieldValues['B2B_PRJCODE'],qyTax.FieldValues['B2B_TPCODE']]);
end;

procedure TfmPrtTaxNew.qgFooterBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  //세금계산서 용지의 구조땀시..
  if (nLoop = 2) then  begin
    qgFooter.Height := 48;
    nLoop := 0;
    qyTax.Next;
  end
  else
    qgFooter.Height := 100;//115
end;

procedure TfmPrtTaxNew.qgHeaderBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var sAmount,sTmp,sTp_RegNo:String;
   i,nLen : Integer;
begin
  qlYear.Caption := Copy(qyTax.FieldValues['MAKEDATE'],3,2);
  qlMon.Caption := Copy(qyTax.FieldValues['MAKEDATE'],6,2);
  qlDay.Caption := Copy(qyTax.FieldValues['MAKEDATE'],9,2);
  sTp_RegNo := qyTax.FieldByName('TP_REG_NO').AsString;
  //사업자 번호
  for i := 10 downto 1 do begin
      TQrLabel(FindComponent('TP_REGNO'+IntToStr(11-i))).Caption := sTP_REGNO[i];
  end;

  //일련번호1
  sAmount := FloatToStr(qyTax.FieldByName('SerialNo1').AsInteger);
  nLen := Length(sAmount);

  for i := 2 downto 1 do begin
    if (i > nLen) then begin
      TQrLabel(FindComponent('Key2'+IntToStr(i))).Caption := '';
    end else begin
      TQrLabel(FindComponent('Key2'+IntToStr(nLen-i+1))).Caption := sAmount[i];
    end
  end;

  //일련번호2
  sAmount := FloatToStr(qyTax.FieldByName('SerialNo2').AsInteger);
  nLen := Length(sAmount);
  for i := 4 downto 1 do begin
    if (i > nLen) then begin
      TQrLabel(FindComponent('Key1'+IntToStr(i))).Caption := '';
    end else begin
      TQrLabel(FindComponent('Key1'+IntToStr(nLen-i+1))).Caption := sAmount[i];
    end
  end;
  //과세표준
  sAmount := FloatToStr(qyTax.FieldByName('SUP_AMOUNT').AsFloat);
  nLen := Length(sAmount);
  blank.Caption := IntToStr(11-nLen);
  for i := 11 downto 1 do begin
    if (i > nLen) then begin
      TQrLabel(FindComponent('Std'+IntToStr(i))).Caption := '';
    end else begin
      TQrLabel(FindComponent('Std'+IntToStr(nLen-i+1))).Caption := sAmount[i];
    end;
  end;
  //세액
  sAmount := FloatToStr(qyTax.FieldByName('VAT_AMOUNT').AsFloat);
  nLen := Length(sAmount);
  for i := 10 downto 1 do begin
    if (i > nLen) then begin
      TQrLabel(FindComponent('Tax'+IntToStr(i))).Caption := '';
    end else begin
      TQrLabel(FindComponent('Tax'+IntToStr(nLen-i+1))).Caption := sAmount[i];
    end
  end;
  rtUptae.Lines.Clear;
  rtJongMok.Lines.Clear;
  rtBigo.Lines.Clear;
  rtUptae.Lines.Text := qyTp.FieldByName('UPTAE').AsString;
  rtJongMok.Lines.Text := qyTp.FieldByName('JONGMOK').AsString;
  rtbIGO.Lines.Text := qyTax.FieldByName('BIGO').AsString;
  rtTp_Uptae.Lines.Text := qyTax.FieldByName('TP_UPTAE').AsString;
  rtTp_JongMok.Lines.Text := qyTax.FieldByName('TP_JONGMOK').AsString;
  qlTotal.Caption := FormatFloat('#,###', qyTax.FieldByName('TOTAL_AMOUNT').AsFloat);
  sTmp := qytax.FieldByName('TP_NAME').AsString;
  if Length(sTmp) > 18 then begin
    case ByteType(sTmp, 18) of
     mbLeadByte   : begin
       qlTpName.Caption := Copy(sTmp,1,17)+' '+Copy(sTmp,18,Length(sTmp));
     end;
     else begin
       qlTpName.Caption := Copy(sTmp,1,18)+' '+Copy(sTmp,19,Length(sTmp));
     end;
    end;
  end else begin
    qlTpName.Caption := sTmp;
  end;
  if (qyTax.FieldByName('TAX_DIVI').AsString='10') then
    qsDivi.Top := 6
  else
    qsDivi.Top := 34;
end;

procedure TfmPrtTaxNew.RegNoPrint(sender: TObject; var Value: String);
begin
  Value := FormatMaskText('ccc-cc-ccccc;0;',Value);
end;

procedure TfmPrtTaxNew.qlItemPrint(sender: TObject; var Value: String);
begin
  if (qyDet.Eof) then
    Value := ''
  else
    Value := Value;

end;

procedure TfmPrtTaxNew.qlQtyPrint(sender: TObject; var Value: String);
begin
  if (qyDet.Eof) then
    Value := ''
  else begin
    Value := FormatFloat('#,###',StrToFloat(Value));
  end;

end;

procedure TfmPrtTaxNew.qlTotalAmountPrint(sender: TObject; var Value: String);
begin
    Value := FormatFloat('#,###',StrToFloat(Value));
end;

end.
