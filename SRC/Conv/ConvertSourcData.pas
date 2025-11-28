unit ConvertSourcData;

interface
uses Classes,DB,DBTables,SysUtils, Forms, MaskUtils,Dialogs, Controls,ComCtrls;

  //프로젝트별로 가져온 데이타를 빌링 상세내역에 옮겨놓기..
  procedure uDataConvert(qyOri,qyTmp:TQuery);
  //빌링 내역을 프로젝트별로 가져와서 빌링 상세내역에 옮겨놓기..
  procedure uGetBillingData(var qyOri:TQuery);
  //빌링 내역을 프로젝트별로 가져와서 빌링 상세내역에 옮겨놓기..
  function uIsBillingData(qyTmp:TQuery):Boolean;
  //기존에 가져온 데이타 지우기
  procedure uDeleteBillingData(qyTmp:TQuery);
  //빌링 내역 가져오기
	procedure executeConvert(var qyOri:TQuery; qyTmp:TQuery; APP_DATE, PRJCODE:String;bar:TProgressBar);

var
  sAPP_DATE : String;
  sPRJCODE : String;
  pbBar : TProgressBar;
implementation

uses BillingUtil;

  //빌링 내역 가져오기
procedure executeConvert(var qyOri:TQuery; qyTmp:TQuery; APP_DATE, PRJCODE:String;bar:TProgressBar);
begin
	sAPP_DATE := APP_DATE;
  sPRJCODE := PRJCODE;
  pbBar := bar;
	if (uIsBillingData(qyTmp)) then begin
  	if (MessageDlg('이미 가져온 정보가 있습니다. 삭제하시고 계속하시겠습니까?',
        mtWarning,mbOKCancel,0)=mrOK) then begin
        uDeleteBillingData(qyTmp);
    end else
    	Exit;
  end;
  uGetBillingData(qyOri);
 	uDataConvert(qyOri, qyTmp);
end;

//프로젝트별로 가져온 데이타를 빌링 상세내역에 옮겨놓기..
procedure uDataConvert(qyOri,qyTmp:TQuery);
var sSql : String;
begin
  pbBar.Min := 0;
  pbBar.Position := 0;
  pbBar.Max := qyOri.RecordCount;

  sSQL := 'Insert Into B2BDET_DOCLIST '
        + '(APP_DATE, PRJCODE, GIRONO, DOCNAME, BUSINESSNO, EDISIZE, EDICOUNT )'
        + 'Values(:APP_DATE, :PRJCODE, :GIRONO, :DOCNAME, :BUSINESSNO, :EDISIZE, :EDICOUNT )';
  while not qyOri.Eof do begin
  	with qyTmp do begin
    	Close;
      SQL.Text := sSQL;
      ParamByName('APP_DATE').AsString := sAPP_DATE;
      ParamByName('PRJCODE').AsString := sPRJCODE;
      ParamByName('GIRONO').AsString := Copy(qyOri.FieldByName('GIRONO').AsString,1,12);
      ParamByName('DOCNAME').AsString := qyOri.FieldByName('DOCNAME').AsString;
      ParamByName('BUSINESSNO').AsString := qyOri.FieldByName('BUSINESSNO').AsString;
      ParamByName('EDISIZE').AsFloat := qyOri.FieldByName('EDISIZE').AsFloat;
      ParamByName('EDICOUNT').AsFloat := qyOri.FieldByName('EDICOUNT').AsFloat;
      ExecSQL;
    end;  //with qyTmp do begin
    qyOri.Next;
    pbBar.StepBy(1);
    Application.ProcessMessages;
  end; //while not qyOri.Eof do begin
end;

//빌링 내역을 프로젝트별로 가져와서 빌링 상세내역에 옮겨놓기..
procedure uGetBillingData(var qyOri:TQuery);
var sSql, sDate : String;
	dNextMonth : TDateTime;
begin
    //Conf 파일에서 프로젝트별로 읽어서 송수신 내역을 읽어서 상세내역테이블에 옮겨놓는다.
  sSql := UpperCase(Read2Data(sPRJCODE,'billing'));
  with qyOri do begin
  	Close;
    SQL.Text := sSql;

    ParamByName('STARTDATE').Value := sAPP_DATE+'01';

    sDate := Copy(sAPP_DATE,1,4)+'-'+Copy(sAPP_DATE,5,2)+'-01';
    dNextMonth := IncMonth(StrToDate(sDate),1);
    sDate := FormatDateTime('yyyymmdd',dNextMonth);
    ParamByName('ENDDATE').Value := sDate;
    Open;
  end;
end;

//빌링 내역을 프로젝트별로 가져와서 빌링 상세내역에 옮겨놓기..
function uIsBillingData(qyTmp:TQuery):Boolean;
var sSql : String;
begin
	sSQL := 'select ''X'' from dual '
        + 'where exists (select app_date from b2bdet_doclist where app_date=:app_date and prjcode =:prjcode) ';
 	with qyTmp do begin
    Close;
    SQL.Text := sSQL;
    ParamByName('APP_DATE').AsString := sAPP_DATE;
    ParamByName('prjcode').AsString := sPRJCODE;
    Open;
    Result :=  (RecordCount > 0);
  end;
end;

//기존에 가져온 데이타 지우기
procedure uDeleteBillingData(qyTmp:TQuery);
var sSql : String;
begin
	sSQL := 'delete from b2bdet_doclist where app_date=:app_date and prjcode =:prjcode ';;
 	with qyTmp do begin
    Close;
    SQL.Text := sSQL;
    ParamByName('APP_DATE').AsString := sAPP_DATE;
    ParamByName('prjcode').AsString := sPRJCODE;
    ExecSQL;
  end;
end;

end.
