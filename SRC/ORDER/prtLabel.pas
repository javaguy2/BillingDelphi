unit prtLabel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, DB, DBTables, QRCtrls, ExtCtrls, MaskUtils;

type
  TfmPrtLabel = class(TForm)
    qrLabel: TQuickRep;
    DetailBand1: TQRBand;
    qyTp: TQuery;
    QRSubDetail1: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    qyTpPRJCODE: TStringField;
    qyTpTPCODE: TStringField;
    qyTpTPNAME: TStringField;
    qyTpREG_NO: TStringField;
    qyTpBOSS_NAME: TStringField;
    qyTpTEL_NO: TStringField;
    qyTpFAX_NO: TStringField;
    qyTpADDRESS: TStringField;
    qyTpUSER_PART: TStringField;
    qyTpUSER_NAME: TStringField;
    qyTpUSER_TEL: TStringField;
    qyTpUSER_ID: TStringField;
    qyTpUSER_EMAIL: TStringField;
    qyTpZIPCODE: TStringField;
    qyTpRECV_ZIPCODE: TStringField;
    qyTpRECV_ADDRESS: TStringField;
    qyTpDEF_AMOUNT: TFloatField;
    qyTpAS_AMOUNT: TFloatField;
    qyTpGIRONO: TStringField;
    qyTpUPTAE: TStringField;
    qyTpJONGMOK: TStringField;
    qyTpAMOUNT_KIND: TStringField;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText3Print(sender: TObject; var Value: String);
    procedure QRDBText4Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmPrtLabel: TfmPrtLabel;

implementation
uses order;

{$R *.dfm}

procedure TfmPrtLabel.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  WITH QYTP DO BEGIN
    close;
    if (UpperCase(qrLabel.DataSet.Name) = 'QYORDER') then begin
      Params[0].Value := qrLabel.DataSet.FieldValues['TP_PRJCODE'];
      Params[1].Value := qrLabel.DataSet.FieldValues['TP_TPCODE'];
    end else begin
      Params[0].Value := qrLabel.DataSet.FieldValues['PRJCODE'];
      Params[1].Value := qrLabel.DataSet.FieldValues['TPCODE'];
    end;
    Open;
  end;
end;

procedure TfmPrtLabel.QRDBText3Print(sender: TObject; var Value: String);
begin
  Value := Value + '´Ô ±ÍÇÏ';
end;

procedure TfmPrtLabel.QRDBText4Print(sender: TObject; var Value: String);
begin
  Value := FormatMaskText('ccc-ccc;0;',Value);
end;

end.
