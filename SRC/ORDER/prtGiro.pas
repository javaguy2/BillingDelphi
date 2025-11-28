unit prtGiro;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls,QRPrntr, DB, DBTables, ImgList, ActnList, ComCtrls, ToolWin, StdCtrls,MaskUtils,Math;

type
  TfmPrtGiro = class(TForm)
    qrGiro: TQuickRep;
    DetailBand1: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    GiroNO2: TQRLabel;
    QRDBText11: TQRDBText;
    qrdbAmount: TQRDBText;
    QRDBText2: TQRDBText;
    GiroNO1: TQRLabel;
    QRDBText25: TQRDBText;
    GiroNO3: TQRLabel;
    QRDBText27: TQRDBText;
    QRDBText13: TQRDBText;
    Panel1: TPanel;
    Label3: TLabel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    dtmTerm2: TDateTimePicker;
    dtmTerm1: TDateTimePicker;
    acList: TActionList;
    acPreview: TAction;
    acPrint: TAction;
    acClose: TAction;
    imgBtn2: TImageList;
    qyTp: TQuery;
    dtmNabGi: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    qlTerm: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    cbWon: TComboBox;
    Label5: TLabel;
    cbUt: TComboBox;
    Label6: TLabel;
    qyOrder: TQuery;
    REGNO: TQRLabel;
    qlOcr: TQRLabel;
    procedure QRDBText13Print(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acCloseExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acPreviewExecute(Sender: TObject);
    procedure qlTermPrint(sender: TObject; var Value: String);
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qrGiroBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure cbWonChange(Sender: TObject);
    procedure qrdbAmountPrint(sender: TObject; var Value: String);
  private
    { Private declarations }
    //OCR부분 기록될 금액을 스트링으로 변환.
    function getGiroAmount:String;
    // 고객번호 가져오기 체크 디지트 포함.
    function getCustNo(sCustNo:String):String;
  public
    { Public declarations }
  end;

var
  fmPrtGiro: TfmPrtGiro;

implementation
uses billingutil;
{$R *.dfm}

procedure TfmPrtGiro.QRDBText13Print(sender: TObject; var Value: String);
begin
  Value := Value + ' - '+ FloatToStr(qyOrder.FieldValues['SerialNo2']);
end;

procedure TfmPrtGiro.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  action := caFree;
end;

procedure TfmPrtGiro.acCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmPrtGiro.acPrintExecute(Sender: TObject);
begin
  qrGiro.Print;
end;

procedure TfmPrtGiro.acPreviewExecute(Sender: TObject);
begin
  qrGiro.Preview;
end;

procedure TfmPrtGiro.qlTermPrint(sender: TObject; var Value: String);
begin
  Value := FormatDateTime('yyyy/mm/dd',dtmTerm1.date)+' ~ '+ FormatDateTime('yyyy/mm/dd',dtmTerm2.date);
end;

procedure TfmPrtGiro.QRLabel3Print(sender: TObject; var Value: String);
begin
  Value := FormatDateTime('yyyy/mm/dd',dtmNabgi.date);
end;
//OCR부분 기록될 금액을 스트링으로 변환.
function TfmPrtGiro.getGiroAmount:String;
var
    nTmp,nUt : Extended;
    nValue,nTmpValue,nLen,i : integer;
    sChk,sTmp : String;
begin
  sChk := '137137137';
  nTmp := qyOrder.FieldbyName('Total_Amount').AsFloat;
  Case cbWon.ItemIndex of
    1 : begin //절사
      nUt := power(10,cbUt.ItemIndex+1);
      nTmp := (nTmp / nUt) * nUt;
    end;
    2 : begin //반올림
      nUt := power(10,cbUt.ItemIndex+1);
      nTmp := Round(nTmp / nUt) * nUt;
    end;
    3 : begin //올림
      nUt := power(10,cbUt.ItemIndex+1);
      nTmp := Round((nTmp / nUt)+0.5) * nUt;
    end;
  end;
  sTmp := FloatToStr(nTmp);
  nLen := Length(sTmp);
  nValue := 0;
  for i := 0 to (nLen-1) do begin//체크값 적용은 뒤에서부터..
    //체크값 자리수와 고객번호를 곱한다.
    nTmpValue := StrToInt(sTmp[nLen-i]) * StrToInt(sChk[9-i]);
    //누적한다.
    nValue := nValue + nTmpValue;
  end;
  //누적한 값을 10으로 나누어 나머지를 취한다
  nValue := (nValue mod 10);
  //값이 0이면 그냥 사용하고 0보다 크면10에서 뺀 수를 구한다..
  if nValue > 0 then
    nValue := 10 - nValue;

  Result := '+'+FormatFloat('###0',nTmp)+IntToStr(nValue)+'<';
end;
// 고객번호 가져오기 체크 디지트 포함.
function TfmPrtGiro.getCustNo(sCustNo:String):String;
var
    nValue,nTmp , nLen,i : Integer;
    sTmp,sChk : String;
begin
  sChk := '2121212121212121212';
//  sCustNo := FloatToStr(StrToFloat(sCustNO));//고객번호 앞에 000값도 들어 오는데 체크 디지트 계산시 필요 없슴.
  nLen := Length(sCustno); //532614 (6)
  nValue := 0;
  for i := 0 to nLen-1 do begin//체크값 적용은 뒤에서부터..
    //체크값 자리수와 고객번호를 곱한다.
    sTmp := IntToStr(StrToInt(sCustNo[nLen-i]) * StrToInt(sChk[19-i]));
    //나온값의 각각 자릿수를 합한다.
    if (Length(sTmp) > 1) then
       nTmp := StrToInt(sTmp[1]) + StrToInt(sTmp[2])
    else
       nTmp := StrToInt(sTmp[1]);
    //누적한다.
    nValue := nValue + nTmp;
  end;
  //누적한 값을 10으로 나누어 나머지를 취한다
  nValue := (nValue mod 10);
  //값이 0이면 그냥 사용하고 0보다 크면10에서 뺀 수를 구한다..
  if nValue > 0 then
    nValue := 10 - nValue;

  Result := '+'+sCustNo+IntToStr(nValue)+'+';
end;

procedure TfmPrtGiro.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var sSql,sTmpCode, sTmpAmount,sTmpCustNo,sTmpGiro : String;
begin
  sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:P1 AND TPCODE=:P2';
  UOpenSQL(qyTp,sSql, [qyOrder.FieldValues['TP_PRJCODE'],qyOrder.FieldValues['TP_TPCODE']]);
  RegNo.Caption := FormatMaskText('ccc-cc-ccccc;0;',qyTp.FieldByName('REG_NO').AsString);

  GiroNo1.Caption := qyTp.fieldByName('GIRONO').AsString;
  GiroNo2.Caption := qyTp.fieldByName('GIRONO').AsString;
  GiroNo3.Caption := qyTp.fieldByName('GIRONO').AsString;

  //OCR부분 기록..
  //code   5432109876543210987654321098765432109876543210987654321
  sTmpCode := Format('%-9s',['<11<']); //'11'장표코드
  //금액 (최대 10자리+CheckDigit 1 + Special Character 2)
  sTmpAmount := getGiroAmount;   // +1234567+ (9)
  sTmpAmount := Format('%13s',[getGiroAmount]);
  //최대 20 + Special Character 2
  sTmpCustNo := Format('%23s',[getCustNo(GiroNO1.Caption)]);
  //최대7자리 + Special Character 2
  sTmpGiro := '<6973173+';
  sTmpGiro := format('%9s',[sTmpGiro]);
  qlOcr.Caption := sTmpGiro+sTmpCustNo+sTmpAmount+' '+sTmpCode;

end;

procedure TfmPrtGiro.qrGiroBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  qyOrder.First;
end;

procedure TfmPrtGiro.cbWonChange(Sender: TObject);
begin
  if (cbWon.ItemIndex = 0) then begin
    cbUt.Enabled := false;
  end else begin
    cbUt.Enabled := true;
  end;
end;

procedure TfmPrtGiro.qrdbAmountPrint(sender: TObject; var Value: String);
var nTmp,nUt : Extended;
begin
  nTmp := qyOrder.FieldbyName('Total_Amount').AsFloat;
  Case cbWon.ItemIndex of
    0 : Value := Value;
    1 : begin //절사
      nUt := power(10,cbUt.ItemIndex+1);
      nTmp := (nTmp / nUt) * nUt;
      Value := FormatFloat('#,##0',nTmp);
    end;
    2 : begin //반올림
      nUt := power(10,cbUt.ItemIndex+1);
      nTmp := Round(nTmp / nUt) * nUt;
      Value := FormatFloat('#,##0',nTmp);
    end;
    3 : begin //올림
      nUt := power(10,cbUt.ItemIndex+1);
      nTmp := Round((nTmp / nUt)+0.5) * nUt;
      Value := FormatFloat('#,##0',nTmp);
    end;
  end;
end;


end.
