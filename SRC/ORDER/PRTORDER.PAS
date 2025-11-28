unit prtorder;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, DBTables,MaskUtils;

type
  TfmPrtOrder = class(TForm)
    qrOrder: TQuickRep;
    DetailBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRLabel25: TQRLabel;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape48: TQRShape;
    QRShape47: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    qrOrdDet: TQRSubDetail;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape27: TQRShape;
    qyTp: TQuery;
    qyB2Btp: TQuery;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape14: TQRShape;
    QRShape12: TQRShape;
    QRShape11: TQRShape;
    QRShape6: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape62: TQRShape;
    QRShape64: TQRShape;
    QRShape3: TQRShape;
    QRShape7: TQRShape;
    QRShape2: TQRShape;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape5: TQRShape;
    QRShape8: TQRShape;
    QRLabel5: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape13: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape15: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRShape26: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape36: TQRShape;
    QRDBText22: TQRDBText;
    rtJongMok: TQRRichText;
    rtUptae: TQRRichText;
    qyUser: TQuery;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    qlUser_Name: TQRLabel;
    qlUser_Tel: TQRLabel;
    qlUser_Email: TQRLabel;
    qldetSup: TQRLabel;
    qldetTax: TQRLabel;
    qlSup: TQRLabel;
    qlDly: TQRLabel;
    qlTotal: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRDBText17: TQRDBText;
    QRLabel29_1: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel43: TQRLabel;
    QRLabel13: TQRLabel;
    procedure QRDBText10Print(sender: TObject; var Value: String);
    procedure qrOrdDetNeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qrOrdDetAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBText11Print(sender: TObject; var Value: String);
    procedure qrOrderBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRDBText19Print(sender: TObject; var Value: String);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText1Print(sender: TObject; var Value: String);
    procedure QRDBText22Print(sender: TObject; var Value: String);
    procedure qldetSupPrint(sender: TObject; var Value: String);
    procedure qldetTaxPrint(sender: TObject; var Value: String);
    procedure qlUser_NamePrint(sender: TObject; var Value: String);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText18Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    nLoop : Integer;
    subSup, subTax, totTax,totdly,total:Extended;
  public
    { Public declarations }
  end;

var
  fmPrtOrder: TfmPrtOrder;

implementation
uses order,main,billingUtil;
Var Temp_addr, Temp_tpname, Temp_username, Temp_zipcode : String;
{$R *.dfm}

procedure TfmPrtOrder.QRDBText10Print(sender: TObject; var Value: String);
begin
  Value := FormatMaskText('cccc년cc월cc일;0;', StringReplace(Value,'-','',[rfReplaceAll]));
end;

procedure TfmPrtOrder.qrOrdDetNeedData(Sender: TObject;
  var MoreData: Boolean);
var sSql : String;
begin
  MoreData := false;
  if (Not fmOrder.qyDet.eof) or (nLoop <=6) then begin
    MoreData := true;
    nLoop := nLoop +1;
    if (Not fmOrder.qyDet.eof )then begin
      sSql := 'SELECT * FROM B2BUSER WHERE USERID =:USERID';
      UOpenSQL(qyUser,sSql,[fmOrder.qyOrder.FieldValues['USERID']]);
      qlUser_Name.Caption := qyUser.FieldValues['USER_Name'];
      qlUser_TEL.Caption := qyUser.FieldValues['USER_TEL'];
      qlUser_EMAIL.Caption := qyUser.FieldValues['USER_EMAIL'];
      subSup := subSup + fmOrder.qyDet.FieldByName('Sup_Amount').AsFloat;
      subTax := subTax + fmOrder.qyDet.FieldByName('VAT_Amount').AsFloat;
    end;
  end;

end;

procedure TfmPrtOrder.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  nLoop := 0;
  fmOrder.qyDet.first;

end;

procedure TfmPrtOrder.qrOrdDetAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  fmOrder.qyDet.Next;
end;

procedure TfmPrtOrder.QRDBText11Print(sender: TObject; var Value: String);
begin
  if (Not fmOrder.qyDet.eof) then begin
    if (Value ='0') then
      Value :=''
    else
      Value := Value;
  end else
    Value := '';
end;

procedure TfmPrtOrder.qrOrderBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  qyTp.Open;
  qyB2Btp.Open;
  Totdly :=0;
  Total :=0;
  TotTax :=0;
end;

procedure TfmPrtOrder.QRDBText19Print(sender: TObject; var Value: String);
begin
  Value := '\'+Value+'원';
end;

procedure TfmPrtOrder.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  subSup := 0;
  subTax := 0;
  rtUptae.Lines.Text := qyB2BTp.FieldByName('UPTAE').AsString;
  rtJongMok.Lines.Text := qyB2BTp.FieldByName('JONGMOK').AsString;
  qlSup.Caption := FormatFloat('#,###',fmOrder.qyOrder.FieldByName('TAX_Amount').AsFloat);
  qlDly.Caption  := FormatFloat('#,###',fmOrder.qyOrder.FieldByName('DLy_Amount').AsFloat);
  qltotal.Caption := FormatFloat('#,###',fmOrder.qyOrder.FieldByName('TOTAL_Amount').AsFloat);

   Temp_addr := '';
   Temp_tpname := '';
   Temp_username := '';
   Temp_zipcode := '';

   Temp_addr := qyTp.fieldbyname('RECV_ADDRESS').asstring;
   Temp_tpname := qyTp.fieldbyname('TPNAME').asstring;
   Temp_username := qyTp.fieldbyname('USER_NAME').asstring;
   Temp_zipcode := qyTp.fieldbyname('RECV_ZIPCODE').asstring;
end;

procedure TfmPrtOrder.QRDBText1Print(sender: TObject; var Value: String);
begin
  Value := FormatMaskText('ccc-cc-ccccc;0;',Value);
end;

procedure TfmPrtOrder.QRDBText22Print(sender: TObject; var Value: String);
begin
  Value := Value + ' - '+ FloatToStr(fmOrder.qyOrder.FieldValues['SerialNo2']);
end;

procedure TfmPrtOrder.qldetSupPrint(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,###',subSup);
end;

procedure TfmPrtOrder.qldetTaxPrint(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,###',subTax);
end;

procedure TfmPrtOrder.qlUser_NamePrint(sender: TObject; var Value: String);
begin
  Value := Value + ' 대리';
end;

procedure TfmPrtOrder.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   qrlabel29_1.Caption := '';
   qrlabel29.Caption := '';
   qrlabel30.Caption := '';
   qrlabel41.Caption := '';
   qrlabel42.Caption := '';

   Temp_addr := WideString(Temp_addr);
   if (Length(Temp_addr) > 60) then begin
   	qrlabel29_1.Caption := Copy(Temp_addr,1,60);
   	qrlabel29.Caption := Copy(Temp_addr,60,Length(Temp_addr));
   end else begin
   qrlabel29.Caption := Temp_addr;
   end;
   qrlabel30.Caption := Temp_tpname;
   qrlabel41.Caption := Temp_username;
   qrlabel42.Caption := Copy(Temp_zipcode,1,3) + '-' + Copy(Temp_zipcode,4,3);
end;

procedure TfmPrtOrder.QRDBText18Print(sender: TObject; var Value: String);
var startdate,enddate:String;
begin
  startDate := Value+'-01';
  endDate := DateToStr(IncMonth(StrToDate(startDate),1)-1);
  vALUE :=startDate + ' ~ ' + endDate;//사용기간       11,1
end;

end.
