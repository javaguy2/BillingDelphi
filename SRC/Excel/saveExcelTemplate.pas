unit saveExcelTemplate;

interface
uses Classes,DB,DBTables,Dialogs,Variants,ComObj,SysUtils,Excel2000;

var
	XLApp, SelectSheet : Variant;
  procedure Order2Excel(fileName : String);
  //엑셀 템플리트 파일을 연다. Sheet를 지정하지 않으면 첫번째 Sheet
  procedure openExcelTemplate(fileName : String; sheetIndex:Integer=1);
  procedure OrderList2Excel();
	procedure OrderDetail2Excel();
  procedure DetailList(fileName : String);
  procedure DetailList2Excel(qry:TQuery;SAPP_DATE:String);
  //엑셀 Cell에 라인 그리기
  procedure drawLine2Cell(SelectCell:OleVariant);

implementation

uses order, BillingUtil,main;

//엑셀 템플리트 파일을 연다.
procedure openExcelTemplate(fileName : String; sheetIndex:Integer=1);
begin
  XLApp := CreateOleObject('Excel.Application');
  XLApp.Visible := false;
  XLApp.WorkBooks.Open(fileName);
//  XLApp.WorkBooks.Open('D:\Project\DELPHI\B2BOfficer\거래명세서.xls');
  SelectSheet := XLApp.Sheets[sheetIndex];
end;

procedure Order2Excel(fileName : String);
var sSQl : String;
begin
	with fmOrder.qyTmp do begin
  	Close;
		sSql := 'SELECT * FROM B2BTP WHERE PRJCODE =:PRJCODE and TPCODE=:TPCODE';
    SQL.Text := sSQL;
    ParamByName('PRJCODE').AsString := fmOrder.qyOrder.FieldByName('TP_PRJCODE').AsString;
    ParamByName('TPCODE').AsString := fmOrder.qyOrder.FieldByName('TP_TPCODE').AsString;
    Open;
    openExcelTemplate(fileName);
    OrderList2Excel();
    OrderDetail2Excel();
    Close;
  XLApp.Visible := true;
  end;
end;

procedure DetailList(fileName : String);
var sSql : String;
begin
  openExcelTemplate(fileName);
	with fmOrder.qyTmp do begin
		try
      Close;
      sSql := Read2Data('ORDER','list');
      {
      sSql := 'select k.sdesc 업무, l.sdocname 문서명, DKXEDI, SECXML, TSIEDI, SUBTOTAL '
            + '  from b2bdoclist l, b2bdockind k, '
            + '       ( select doc.docname, sum(edicount) SUBTOTAL, '
            + '                decode(doc.prjcode,''0001'',sum(edicount) , 0) DKXEDI, '
            + '                decode(doc.prjcode,''0002'',sum(edicount) , 0) SECXML, '
            + '                decode(doc.prjcode,''0003'',sum(edicount) , 0) TSIEDI '
            + '           from b2bdet_doclist doc, b2btp tp '
            + '          where tp.reg_no = doc.businessno '
            + '            and doc.app_date=:APP_DATE '
            + '            and tp.prjcode=:PRJCODE and tp.tpcode=:TPCODE '
            + '       group by doc.docname, doc.prjcode) doc '
            + '       where l.sdocname= doc.docname(+) '
            + '         and l.scode=k.scode '
            + '    order by k.scode ';
      }
      SQL.Text := sSQL;
      ParamByName('APP_DATE').AsString := fmOrder.qyOrder.FieldByName('APP_DATE').AsString;
      ParamByName('PRJCODE').AsString := fmOrder.qyOrder.FieldByName('TP_PRJCODE').AsString;
      ParamByName('TPCODE').AsString := fmOrder.qyOrder.FieldByName('TP_TPCODE').AsString;
      Open;
      DetailList2Excel(fmOrder.qyTmp,fmOrder.qyOrder.FieldByName('APP_DATE').AsString);
  //		XLApp.WorkBooks.Add;
      SelectSheet.SaveAs(fmMain.exePath+fmOrder.qyOrder.FieldByName('TP_PRJCODE').AsString+'_'+fmOrder.qyOrder.FieldByName('TP_NAME').AsString);
      XLApp.DisplayAlerts := False;
      SelectSheet       := NULL;
      XLApp.WorkBooks.Close;
  //   	XLApp.WorkBooks    := NULL;

  //    XLApp.Visible := true;
  	finally
   		XLApp.Quit;
    end;
  end;
end;

procedure DetailList2Excel(qry:TQuery;SAPP_DATE:String);
var nRow,nStartRow, i : Integer;
    sKind :String;
begin
  nStartRow := 6;
  nRow := nStartRow;
  qry.First;
  SelectSheet.Cells[ 2, 2].Value := '한국IPC 문서 송수신 건수('+Copy(SAPP_DATE,1,4)+'년 '+Copy(SAPP_DATE,5,2)+'월분)';
  SelectSheet.Cells[ 3, 3].Value := fmOrder.qyOrder.fieldByName('TP_NAME').AsString;
  for i := 0 to qry.FieldCount-1 do begin
    SelectSheet.Cells[5, i+2].Value := qry.Fields[i].FieldName;
    drawLine2Cell(SelectSheet.Cells[5, I+2]);
  end;
  inc(nRow);//1증가
  while not qry.eof do begin
    //DKXEDI, SECXML, TSIEDI
    for i := 0 to qry.FieldCount -1 do begin
      if (i=0) then begin
        if (sKind <> qry.Fields[0].AsString) then
    			SelectSheet.Cells[nRow, I+2].value := qry.Fields[i].AsString;
      end else if (i > 0) then begin
    		SelectSheet.Cells[nRow, I+2].value := qry.Fields[i].AsString;
      end;
      drawLine2Cell(SelectSheet.Cells[nRow, I+2]);
    end;
    sKind := qry.Fields[0].AsString;
  	qry.next;
    inc(nRow);
  end;
  drawLine2Cell(SelectSheet.Cells[nRow, 1]);
  SelectSheet.Cells[nRow, 2].value := '합계';
  drawLine2Cell(SelectSheet.Cells[nRow, 2]);
  for i := 3 to qry.FieldCount  do begin
    SelectSheet.Cells[nRow, I+1].value := '=SUM('+CHAR(65+i)+IntToSTr(nStartRow)+':'+CHAR(65+i)+IntToSTr(nRow-1)+')';
    drawLine2Cell(SelectSheet.Cells[nRow, I+1]);
  end;

end;


procedure OrderList2Excel();
var startDate, endDate:String;
begin
  startDate := Copy(fmOrder.qyOrder.FieldByName('APP_DATE').AsString,1,4)+'-'+Copy(fmOrder.qyOrder.FieldByName('APP_DATE').AsString,5,2)+'-01';
  endDate := DateToStr(IncMonth(StrToDate(startDate),1)-1);
	SelectSheet.Cells[ 8, 1].Value := fmOrder.qyTmp.FieldByName('TPNAME').AsString+ '귀하';//상호명     			8,3
  SelectSheet.Cells[10, 1].Value := 'MAILBOX ID : ' +fmOrder.qyTmp.FieldByName('MAILBOXID').AsString;//메일박스       10,1
  SelectSheet.Cells[11, 1].Value := '사 용 기 간  : '+startDate + ' ~ ' + endDate;//사용기간       11,1
  SelectSheet.Cells[12, 1].Value := '청구 마감일  : '+fmOrder.qyOrder.FieldByName('ORDERDATE').AsString;//청구마감일     12,1
  SelectSheet.Cells[29, 8].Value := fmOrder.qyOrder.FieldByName('SUP_AMOUNT').AsString;//공급금액합계   29,5
  SelectSheet.Cells[29,10].Value := fmOrder.qyOrder.FieldByName('VAT_AMOUNT').AsString;//세액합계       29,6
  SelectSheet.Cells[31, 6].Value := fmOrder.qyOrder.FieldByName('TAX_AMOUNT').AsString;//총합계금액     31,2
  SelectSheet.Cells[34, 2].Value := '\'+FormatFloat('#,###.####',fmOrder.qyOrder.FieldByName('TOTAL_AMOUNT').AsFloat)+'(V.A.T. 포함)';//청구금액       34,2//연체금액 포함..
  SelectSheet.Cells[46, 8].Value := fmOrder.qyTmp.FieldByName('RECV_ADDRESS').AsString;//청구지주소     46,8
  SelectSheet.Cells[47, 8].Value := fmOrder.qyTmp.FieldByName('TPNAME').AsString;//청구지상호     47,8
  SelectSheet.Cells[48, 8].Value := fmOrder.qyTmp.FieldByName('USER_NAME').AsString;//청구지대표자명 48,8
  SelectSheet.Cells[49, 8].Value := fmOrder.qyTmp.FieldByName('RECV_ZIPCODE').AsString;//청구지우편번호 49,8
end;

procedure OrderDetail2Excel();
var nRow, nCnt : Integer;
begin
	nRow := 18;
  nCnt := 0;
  fmOrder.qyDet.first;
	while not fmOrder.qyDet.Eof do begin
    SelectSheet.Cells[nRow, 1].Value := fmOrder.qyDet.FieldByName('ITEMNAME').AsString;//품명   18,1
    SelectSheet.Cells[nRow, 4].Value := fmOrder.qyDet.FieldByName('ITEMSIZE').AsString;//규격   18,2
    SelectSheet.Cells[nRow, 5].Value := fmOrder.qyDet.FieldByName('ITEM_CNT').AsFloat;//수량   18,3
    SelectSheet.Cells[nRow, 6].Value := fmOrder.qyDet.FieldByName('BASIC_AMOUNT').AsFloat;//단가   18,4
    SelectSheet.Cells[nRow, 8].Value := fmOrder.qyDet.FieldByName('SUP_AMOUNT').AsFloat;//금액   18,5
    SelectSheet.Cells[nRow,10].Value := fmOrder.qyDet.FieldByName('VAT_AMOUNT').AsFloat;//부가세액   18,6
    fmOrder.qyDet.Next;
    Inc(nRow);
  end;
end;

procedure drawLine2Cell(SelectCell:OleVariant);
begin
//  SelectSheet.Range[SelectCell].HorizontalAlignment := xlcenter;
  SelectCell.borders[xlEdgeLeft].LineStyle := xlContinuous;
  SelectCell.borders[xlEdgeLeft].ColorIndex := 1;
  SelectCell.borders[xlEdgeRight].LineStyle := xlContinuous;
  SelectCell.borders[xlEdgeRight].ColorIndex := 1;
  SelectCell.borders[xlEdgeBottom].LineStyle := xlContinuous;
  SelectCell.borders[xlEdgeBottom].ColorIndex := 1;
  SelectCell.borders[xlEdgeTop].LineStyle := xlContinuous;
  SelectCell.borders[xlEdgeTop].ColorIndex := 1;
end;
end.

