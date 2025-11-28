unit prtRep01;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, ActnList, ImgList, StdCtrls, ComCtrls, ToolWin,
  ExtCtrls, QuickRpt, QRCtrls,MaskUtils;

type
  TfmRep01 = class(TForm)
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
    qrRep01: TQuickRep;
    qyTmp1: TQuery;
    TitleBand1: TQRBand;
    QRLabel1: TQRLabel;
    SummaryBand1: TQRBand;
    qgMisu: TQRGroup;
    qlPRJNAME: TQRLabel;
    qyTmp: TQuery;
    detMisu: TQRBand;
    qlTPNAME: TQRLabel;
    qlSupAmount: TQRLabel;
    qlAsAmount: TQRLabel;
    qlDlyAmount: TQRLabel;
    QRBand1: TQRBand;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    qlAPPDATE: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    qlBefSupAmount: TQRLabel;
    QRShape13: TQRShape;
    QRShape12: TQRShape;
    QRShape14: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    qlCnt: TQRLabel;
    qlBefCnt: TQRLabel;
    QRShape1: TQRShape;
    QRShape6: TQRShape;
    dtmApp: TDateTimePicker;
    Label4: TLabel;
    qlBEFAPPDATE: TQRLabel;
    qlMAKE: TQRLabel;
    QRExpr2: TQRExpr;
    qlGBefAmount: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape4: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape5: TQRShape;
    QRLabel16: TQRLabel;
    QRShape7: TQRShape;
    QRShape10: TQRShape;
    QRLabel17: TQRLabel;
    QRShape15: TQRShape;
    QRShape19: TQRShape;
    qlSend: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    qlBasic: TQRLabel;
    QRShape27: TQRShape;
    qlRate: TQRLabel;
    QRShape28: TQRShape;
    QRLabel18: TQRLabel;
    qlSeq: TQRLabel;
    QRExpr3: TQRExpr;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    qrExGTax: TQRExpr;
    QRExpr7: TQRExpr;
    QRShape39: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    qrExTax: TQRExpr;
    QRExpr12: TQRExpr;
    QRLabel5: TQRLabel;
    qlBefGCnt: TQRLabel;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    qlGTotRate: TQRLabel;
    qlTotRate: TQRLabel;
    ChildBand1: TQRChildBand;
    QRLabel30: TQRLabel;
    ToolButton1: TToolButton;
    acExcel: TAction;
    QRLabel31: TQRLabel;
    QRShape67: TQRShape;
    qlSpAmount: TQRLabel;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    qrExTSP: TQRExpr;
    qrEXSP: TQRExpr;
    QRShape70: TQRShape;
    PageHeaderBand1: TQRBand;
    QRShape53: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRLabel26: TQRLabel;
    QRShape60: TQRShape;
    QRLabel27: TQRLabel;
    QRShape61: TQRShape;
    QRLabel28: TQRLabel;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRLabel29: TQRLabel;
    QRLabel32: TQRLabel;
    QRShape71: TQRShape;
    procedure FormCreate(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure qrRep01BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure acInsertExecute(Sender: TObject);
    procedure detMisuBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qlGBefAmountPrint(sender: TObject; var Value: String);
    procedure qgMisuBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure acPrintExecute(Sender: TObject);
    procedure qlBefGCntPrint(sender: TObject; var Value: String);
    procedure QRLabel5Print(sender: TObject; var Value: String);
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure qlTotRatePrint(sender: TObject; var Value: String);
    procedure qlGTotRatePrint(sender: TObject; var Value: String);
    procedure acExcelExecute(Sender: TObject);
  private
    { Private declarations }
     GAftAmount,TotAftAmount,TotbefAmount,TotbefCnt,GBefCnt,GBefAmount : Extended;
     nSeq : integer;
     //자료 가져오기
     procedure doPrint;
  public
    { Public declarations }
  end;

var
  fmRep01: TfmRep01;

implementation
uses BillingUtil, QRExpr;
{$R *.dfm}

procedure TfmRep01.FormCreate(Sender: TObject);
var sSql : String;
begin
  sSql := 'SELECT PRJCODE,PRJNAME FROM B2BPRJ order by prjcode ';
  UOpenSQL(qyTmp,sSql,[]);
  dtmApp.Date := IncMonth(now,-1);
  cbPrj.Clear;
  cbPrj.Items.Add('전체 프로젝트 검색');
  While (not qyTmp.Eof) do begin
    cbPrj.Items.Add(qyTmp.FieldByName('PRJCODE').AsString+':'+qyTmp.FieldByName('PRJNAME').AsString);
    qyTmp.Next;
  end;
  qyTmp.Close;
  cbPrj.ItemIndex := 0;

end;

procedure TfmRep01.acCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmRep01.qrRep01BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  qyTmp.First;
  TotbefAmount := 0;
  TotAftAmount := 0;
  Totbefcnt := 0;
  nSeq := 0;
end;

procedure TfmRep01.acInsertExecute(Sender: TObject);
begin
  doPrint;
  qrRep01.Preview;
end;
//자료 가져오기
procedure TfmRep01.doPrint;
var sSql,sTmp,sPrjCode, sAPPDATE, sOLDAPPDATE: String;
begin
  if (cbPrj.ItemIndex > 0) then begin
    sPrjCode := cbPrj.Items[cbPrj.ItemIndex];
    sPrjCode := Copy(sPrjCode, 1, Pos(':',sPrjCode)-1);
	end;
  sAPPDATE := FormatDateTime('yyyymm',dtmApp.Date);
	//전월 가져오기
  sOLDAPPDATE :=  FormatDateTime('yyyymm', IncMonth(dtmApp.Date,-1));
  sSQL := 'SELECT l.app_date, l.serialno1, l.serialno2, l.tp_name, l.tp_prjcode, '
        + '				l.tp_tpcode, l.dly_amount, l.tax_amount, t.item_cnt, '
        + '       t.send_amount, t.sp_amount, t.def_amount, t.as_amount, '
        + '       old.OLD_ITEM_CNT, old.OLD_TAX_AMOUNT '
        + '  FROM b2border_list l, '
        + '       (SELECT   app_date, serialno1, serialno2, SUM (item_cnt) item_cnt, '
        + '                 SUM (decode(divi, 1,tax_amount,2,tax_amount,3,tax_amount,0)) send_amount,  '
        + '                 SUM (DECODE (divi, 4, sup_amount, 0)) sp_amount,   '
        + '                 SUM (DECODE (divi, 5, sup_amount, 0)) def_amount, '       //부가세가 붙으면 안됨.
        + '                 SUM (DECODE (divi, 6, sup_amount, 0)) as_amount  '        //부가세가 붙으면 안됨.
        + '            FROM b2border_det   '
        + '        GROUP BY app_date, serialno1, serialno2) t,   '
				+ '				(SELECT '''+SAPPDATE+''' as app_date, d.tp_prjcode, d.tp_tpcode,D.ITEM_CNT OLD_ITEM_CNT, D.TAX_AMOUNT OLD_TAX_AMOUNT '
				+ '								   FROM B2BORDER_LIST D '
				+ '								  WHERE D.APP_DATE=:OLDAPP_DATE '  ;
  if (cbPrj.ItemIndex > 0) then begin
  	sSql := sSql + '   and tp_prjcode='''+sPrjCode +''' ' ;
  end;
  sSql := sSql
				+ '									) old     '
        + ' WHERE l.app_date = t.app_date '
        + '   AND l.serialno1 = t.serialno1   '
        + '   AND l.serialno2 = t.serialno2 '
        + '   and l.app_date = old.app_date(+)  '
        + '   and l.tp_prjcode=old.tp_prjcode(+) '
        + '   and l.tp_tpcode=old.tp_tpcode(+)   '
        + '   AND l.app_date = :APP_DATE';
  if (cbPrj.ItemIndex > 0) then begin
    sTmp :=' AND L.TP_PRJCODE = '''+sPrjCode+''' ';
  end;
  sTmp := sTmp + 'ORDER BY L.TP_PRJCODE, L.TP_NAME';
  qlAPPDATE.Caption := FormatMaskText('cccc년cc월;0;',sAPPDATE);
//showMessage(sSql+sTmp);
  UOpenSQL(qyTmp,sSql+sTmp,[sOLDAPPDATE,sAPPDATE]);

  qlBEFAPPDATE.Caption :=  FormatMaskText('cccc년cc월;0;',FormatDateTime('yyyymm', IncMonth(dtmApp.Date,-1)));
  qlMAKE.Caption :=  FormatMaskText('cccc년cc월 세금계산서;0;',FormatDateTime('yyyymm', IncMonth(dtmApp.Date,1)));

end;

procedure TfmRep01.detMisuBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var sSql,sAPPDATE: String;
begin
  nSeq := nSeq +1;
  qlSeq.Caption          := FormatFloat('#,###',nSeq);
  sAPPDATE :=  FormatDateTime('yyyymm', IncMonth(dtmApp.Date,-1));
  qlBefSupAmount.Caption := FormatMaskText('cccc년cc월;0;',sAPPDATE);
  //전월 값 가져오기
//  sSQL := 'SELECT D.ITEM_CNT, D.TAX_AMOUNT FROM B2BORDER_LIST D WHERE D.APP_DATE=:P0'
//         +' AND D.TP_PRJCODE=:P1 AND D.TP_TPCODE=:P2 ';
//  UOpenSQL(qyTmp1,sSql,[sAPPDATE,qyTmp.FieldByName('TP_PRJCODE').AsString
//                      ,qyTmp.FieldByName('TP_TPCODE').AsString]);
  qlTPNAME.Caption       := qyTmp.FieldByName('TP_NAME').AsString;
  qlCnt.Caption          := FormatFloat('#,###',qyTmp.FieldByName('ITEM_CNT').AsFloat);
  qlBasic.Caption        := FormatFloat('#,###',qyTmp.FieldByName('DEF_AMOUNT').AsFloat);

  qlSend.Caption         := FormatFloat('#,###',qyTmp.FieldByName('SEND_AMOUNT').AsFloat);
  qlAsAmount.Caption     := FormatFloat('#,###',qyTmp.FieldByName('AS_AMOUNT').AsFloat);
  qlSpAmount.Caption     := FormatFloat('#,###',qyTmp.FieldByName('SP_AMOUNT').AsFloat);
  qlSUPAmount.Caption    := FormatFloat('#,###',qyTmp.FieldByName('TAX_AMOUNT').AsFloat);
  qlDlyAmount.Caption    := FormatFloat('#,###',qyTmp.FieldByName('DLY_AMOUNT').AsFloat);
  TotAftAmount           := TotAftAmount + qyTmp.FieldByName('TAX_AMOUNT').AsFloat;
  GAftAmount             := GAftAmount + qyTmp.FieldByName('TAX_AMOUNT').AsFloat;
  //전월..
    qlBefSupAmount.Caption := FormatFloat('#,###',qyTmp.FieldByName('OLD_TAX_AMOUNT').AsFloat);
    qlBefCnt.Caption       := FormatFloat('#,###',qyTmp.FieldByName('OLD_ITEM_CNT').AsFloat);
    if (qyTmp.FieldByName('OLD_TAX_AMOUNT').AsFloat > 0) then begin
      qlRate.Caption         := FormatFloat('#0.00',(qyTmp.FieldByName('TAX_AMOUNT').AsFloat
                                                   /qyTmp.FieldByName('OLD_TAX_AMOUNT').AsFloat*100)-100);
    end else begin
      qlRate.Caption := '';
    end;
    GbefCNT                := GBefCNT + qyTmp.FieldByName('OLD_ITEM_CNT').AsFloat;
    GbefAmount             := GbefAmount + qyTmp.FieldByName('OLD_TAX_AMOUNT').AsFloat;
    Totbefcnt              := TotbefCNT + qyTmp.FieldByName('OLD_ITEM_CNT').AsFloat;
    TotbefAmount           := TotbefAmount + qyTmp.FieldByName('OLD_TAX_AMOUNT').AsFloat;

end;

procedure TfmRep01.qlGBefAmountPrint(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,###',GBefAmount);
end;

procedure TfmRep01.qgMisuBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  nSeq := 0;
  GBefAmount := 0;
  UOpenSQL(qyTmp1,'SELECT PRJNAME FROM B2BPRJ WHERE PRJCODE=:PRJCODE',[qyTmp.FieldByName('TP_PRJCODE').AsString]);
  qlPrjName.Caption := qyTmp1.FieldByName('PRJNAME').AsString;
end;

procedure TfmRep01.QRLabel13Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,###',TotBefAmount);
end;

procedure TfmRep01.acPrintExecute(Sender: TObject);
begin
  doPrint;
  qrRep01.Print;

end;

procedure TfmRep01.qlBefGCntPrint(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,###',GBefCNT);

end;

procedure TfmRep01.QRLabel5Print(sender: TObject; var Value: String);
begin
  Value := FormatFloat('#,###',TOTBefCNT);

end;

procedure TfmRep01.SummaryBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//  TotAftAmount :=qrExTax.Value.dblResult;

end;

procedure TfmRep01.qlTotRatePrint(sender: TObject; var Value: String);
var nTmp : Extended;
begin
  if (totBefAmount > 0 ) then begin
    nTmp := Round((TotAftAmount/TotBefAmount)*10000) / 100;
    nTmp := nTmp-100;
      Value := FormatFloat('#0.00',nTmp);
  end else
    Value :='';
  qlTotRate.Caption := Value;
end;

procedure TfmRep01.qlGTotRatePrint(sender: TObject; var Value: String);
var nTmp : Extended;
begin
  if (GBefAmount > 0 ) then begin
    nTmp :=  (GAftAmount/GBefAmount*100);
    Value := FormatFloat('#0.00',(nTmp-100));
  end else
    Value :='';
  qlGTotRate.Caption := Value;
end;

procedure TfmRep01.acExcelExecute(Sender: TObject);
var sTCsv:TStringList;
  nCnt : Integer;
  sSql,sPRJCODE,sText,sAppDATE : String;
begin

  doPrint;
  stCSV := TStringList.create;
  stCSV.Clear;
  stCSV.Add('번호,상호,기본료,건수,송수신금액,유지보수료, 약정요금, 청구금액,연체료,건수,청구금액,증감율');
  qyTmp.first;
  nCnt  :=0;
  sAPPDATE :=  FormatDateTime('yyyymm', IncMonth(dtmApp.Date,-1));
  sPRJCODE := qyTmp.FieldByName('TP_PRJCODE').AsString;
  While not (qyTmp.eof) do begin
    nCnt := nCnt + 1;
    sText :='';
    sText := IntToStr(nCnt)+',';//번호
    sText := sText + qyTmp.FieldByName('TP_NAME').AsString +',';//상호

    sText := sText +  FormatFloat('####',qyTmp.FieldByName('DEF_AMOUNT').AsFloat) + ',';//기본료
    sText := sText +  FormatFloat('####',qyTmp.FieldByName('ITEM_CNT').AsFloat) + ',';//건수
    sText := sText +  FormatFloat('####',qyTmp.FieldByName('SEND_AMOUNT').AsFloat) + ',';//송수신금액
    sText := sText +  FormatFloat('####',qyTmp.FieldByName('AS_AMOUNT').AsFloat) + ',';//유지보수료
    sText := sText +  FormatFloat('####',qyTmp.FieldByName('SP_AMOUNT').AsFloat) + ',';//약정요금
    sText := sText +  FormatFloat('####',qyTmp.FieldByName('TAX_AMOUNT').AsFloat) + ',';//청구금액
    sText := sText +  FormatFloat('####',qyTmp.FieldByName('DLY_AMOUNT').AsFloat) + ',';//연체료
    //전월자료
    sSQL := 'SELECT D.ITEM_CNT, D.TAX_AMOUNT FROM B2BORDER_LIST D WHERE D.APP_DATE=:P0'
           +' AND D.TP_PRJCODE=:P1 AND D.TP_TPCODE=:P2 ';
    UOpenSQL(qyTmp1,sSql,[sAPPDATE,qyTmp.FieldByName('TP_PRJCODE').AsString,qyTmp.FieldByName('TP_TPCODE').AsString]);
    if (qyTmp1.RecordCount > 0 ) then begin
      sText := sText +  FormatFloat('####',qyTmp1.FieldByName('TAX_AMOUNT').AsFloat) + ',';
      sText := sText +  FormatFloat('####',qyTmp1.FieldByName('ITEM_CNT').AsFloat) + ',';
      if (qyTmp1.FieldByName('TAX_AMOUNT').AsFloat > 0) then begin
        sText := sText +  FormatFloat('#0.00',(qyTmp.FieldByName('TAX_AMOUNT').AsFloat
                                                     /qyTmp1.FieldByName('TAX_AMOUNT').AsFloat*100)-100) + ',';
      end else begin
        sText := sText +  '0' + ',';
      end;
    end;

    if (sPRJCODE <> qyTmp.FieldByName('TP_PRJCODE').AsString)then begin
      UOpenSQL(qyTmp1,'SELECT  PRJNAME FROM B2BPRJ WHERE PRJCODE=:PRJCODE',[sPRJCODE]);
      sTCsv.SaveToFile(qyTmp.FieldByName('APP_DATE').AsString+'_'+qyTmp1.FieldByName('PRJNAME').AsString+'.csv');
      stCSV.Clear;
      stCSV.Add('번호,상호,기본료,건수,송수신금액,유지보수료,약정요금, 구금액,연체료,건수,청구금액,증감율');
      sPRJCODE := qyTmp.FieldByName('TP_PRJCODE').AsString;
      nCnt := 0;
    end else begin
      stCSV.Add(sText);
    end;
    qyTmp.Next;
  end;//while
  if (stCSV.Count > 1) then begin
      sTCsv.SaveToFile(qyTmp.FieldByName('APP_DATE').AsString+'_'+sPRJCODE+'.csv');
      stCSV.Clear;
  end;
  MessageDlg('엑셀 파일로 저장이 끝났습니다.',mtConfirmation,[mbok],0);

end;

end.
