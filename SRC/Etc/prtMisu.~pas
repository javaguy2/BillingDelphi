unit prtMisu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, ActnList, ImgList, StdCtrls, ComCtrls, ToolWin,
  ExtCtrls, QuickRpt, QRCtrls,MaskUtils;

type
  TfmPrtMisu = class(TForm)
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    cbPrj: TComboBox;
    imgBtn2: TImageList;
    acList: TActionList;
    acInsert: TAction;
    acPrint: TAction;
    acClose: TAction;
    qrMisu: TQuickRep;
    qyTmp1: TQuery;
    TitleBand1: TQRBand;
    QRLabel1: TQRLabel;
    SummaryBand1: TQRBand;
    qgMisu: TQRGroup;
    qlPRJNAME: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    QRShape4: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    qyTmp: TQuery;
    detMisu: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    qyTmp1APP_DATE: TStringField;
    qyTmp1TP_PRJCODE: TStringField;
    qyTmp1TP_TPCODE: TStringField;
    qyTmp1TP_NAME: TStringField;
    qyTmp1SUP_AMOUNT: TFloatField;
    qyTmp1VAT_AMOUNT: TFloatField;
    qyTmp1TAX_AMOUNT: TFloatField;
    procedure FormCreate(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure QRDBText7Print(sender: TObject; var Value: String);
    procedure qgMisuBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qrMisuBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure acInsertExecute(Sender: TObject);
    procedure detMisuAfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBText3Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    sPrjCode : String;
    sOldTPNAME : String;
  public
    { Public declarations }
  end;

var
  fmPrtMisu: TfmPrtMisu;

implementation
uses BillingUtil;
{$R *.dfm}

procedure TfmPrtMisu.FormCreate(Sender: TObject);
var sSql : String;
begin
  sSql := 'SELECT PRJCODE,PRJNAME FROM B2BPRJ WHERE PRJCODE > '' ''';
  UOpenSQL(qyTmp,sSql,[]);
  cbPrj.Clear;
  cbPrj.Items.Add('전체 프로젝트 검색');
  While (not qyTmp.Eof) do begin
    cbPrj.Items.Add(qyTmp.FieldByName('PRJCODE').AsString+':'+qyTmp.FieldByName('PRJNAME').AsString);
    qyTmp.Next;
  end;
  qyTmp.Close;
  cbPrj.ItemIndex := 0;

end;

procedure TfmPrtMisu.acCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmPrtMisu.acPrintExecute(Sender: TObject);
var sSql,sGroup,sTmp: String;
begin
  sSQL := 'SELECT APP_DATE,TP_PRJCODE, TP_TPCODE,TP_NAME, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
        + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BTAX_LIST '
        + ' WHERE TAX_DIVI=''20''  ';
  sGroup := ' GROUP BY APP_DATE,TP_PRJCODE,TP_TPCODE, TP_NAME'
          + ' ORDER BY TP_PRJCODE, TP_TPCODE,APP_DATE';
  Case (cbPrj.ItemIndex) of
    -1,0 : begin
      sTmp :='';
    end;
    else begin
      sTmp := cbPrj.Items[cbPrj.ItemIndex];
      sPrjCode := Copy(sTmp, 1, Pos(':',sTmp)-1);
      sTmp := ' AND TP_PRJCODE='''+sPrjCode+'''';
    end;
  end;
  UOpenSQL(qyTmp1,sSql+sTmp+sGroup,[]);
  qrMisu.Print;

end;

procedure TfmPrtMisu.QRDBText7Print(sender: TObject; var Value: String);
begin
  Value := FormatMaskText('cccc년cc월;0;',Value);
end;

procedure TfmPrtMisu.qgMisuBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  UOpenSQL(qyTmp,'SELECT PRJNAME FROM B2BPRJ WHERE PRJCODE=:PRJCODE',[qyTmp1.FieldByName('TP_PRJCODE').AsString]);
  qlPrjName.Caption := qyTmp.FieldByName('PRJNAME').AsString;
end;

procedure TfmPrtMisu.qrMisuBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  qyTmp1.First;
  sOldTPNAME :='';
end;

procedure TfmPrtMisu.acInsertExecute(Sender: TObject);
var sSql,sGroup,sTmp: String;
begin
  sSQL := 'SELECT APP_DATE,TP_PRJCODE, TP_TPCODE,TP_NAME, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
        + ' SUM(TAX_AMOUNT) TAX_AMOUNT FROM B2BTAX_LIST '
        + ' WHERE TAX_DIVI=''20''  ';
  sGroup := ' GROUP BY APP_DATE,TP_PRJCODE,TP_TPCODE, TP_NAME'
          + ' ORDER BY TP_PRJCODE, TP_TPCODE,APP_DATE';
  Case (cbPrj.ItemIndex) of
    -1,0 : begin
      sTmp :='';
    end;
    else begin
      sTmp := cbPrj.Items[cbPrj.ItemIndex];
      sPrjCode := Copy(sTmp, 1, Pos(':',sTmp)-1);
      sTmp := ' AND TP_PRJCODE='''+sPrjCode+'''';
    end;
  end;
  UOpenSQL(qyTmp1,sSql+sTmp+sGroup,[]);
  qrMisu.Preview;

end;

procedure TfmPrtMisu.detMisuAfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  sOldTPName := qyTmp1.FieldByName('TP_NAME').AsString;
end;

procedure TfmPrtMisu.QRDBText3Print(sender: TObject; var Value: String);
begin
  if (sOldTPName = Value) then
    Value := ''
  else
    Value := Value;
end;

end.
