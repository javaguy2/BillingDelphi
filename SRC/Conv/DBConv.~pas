unit DBConv;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, DB, DBTables, ImgList, ActnList, StdCtrls, ComCtrls,
  ToolWin, ExtCtrls,Registry, Inifiles, ADODB;

type
  TfmDBConv = class(TForm)
    Panel1: TPanel;
    acList: TActionList;
    acInsert: TAction;
    acPrint: TAction;
    acSearch: TAction;
    acClose: TAction;
    imgBtn2: TImageList;
    opB2b: TOpenDialog;
    qyTmp: TQuery;
    qyTp: TQuery;
    qyOrder: TQuery;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    cbFind: TComboBox;
    acOpen: TAction;
    Label2: TLabel;
    dtmMake: TDateTimePicker;
    Label3: TLabel;
    dtmOrder: TDateTimePicker;
    Label4: TLabel;
    dtmApp: TDateTimePicker;
    qyAmount: TQuery;
    pbDown: TProgressBar;
    qyTmp1: TQuery;
    dbETC: TDatabase;
    qyOriDB: TQuery;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    acConnect: TAction;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSearchExecute(Sender: TObject);
    procedure acCloseExecute(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acOpenExecute(Sender: TObject);
    procedure cbFindSelect(Sender: TObject);
    procedure acConnectExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDBConv: TfmDBConv;

implementation

uses MAIN,BillingUtil, uTPConv, uAmountConv,ConvertSourcData;

{$R *.dfm}

procedure TfmDBConv.FormCreate(Sender: TObject);
begin
  qyTmp.Close;
  qyTmp.Open;
  cbFind.Clear;
  qyTmp.First;
  cbFind.Items.Add('프로젝트를 선택하여 주세요');
  while not(qyTmp.Eof) do begin
    cbFind.Items.Add(qyTmp.FieldByName('PRJCODE').AsString+':'+qyTmp.FieldByName('PRJNAME').AsString);
    qyTmp.Next;
  end;
  cbFind.ItemIndex := 0;
  dtmApp.Date := now;
  dtmMake.Date := now;
  dtmOrder.date := now;
end;

procedure TfmDBConv.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TfmDBConv.acSearchExecute(Sender: TObject);
var sPRJCODE, sAPPDATE : String;
begin
  if (cbFind.ItemIndex <= 0) then begin
    MessageDlg(' 프로젝트명을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;

  sPRJCODE := cbFind.Items[cbFind.ItemIndex];
  sPRJCODE := Copy(sPRJCODE, 1, Pos(':',sPRJCODE)-1);
  sAPPDATE := FormatDateTime('yyyymm',dtmAPP.Date);

  if (MessageDlg(sPRJCODE+' 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;

  try
    {******************************}
    UStartTransaction;
    executeConvert(qyOriDB, qyTmp, sAPPDATE, sPRJCODE,pbDown);
    UCommit;
    MessageDlg('자료 변환하는데 성공하였습니다.',mtConfirmation,[mbOk],0);
    if (sPRJCODE='0005') then begin
      MessageDlg('프로젝트 코드가 [0005:ERP PRO]는 [MailBox 기본료]라는 항목명이'+#13+
                 ' [서비스 이용료]로 적용 되어집니다.',mtConfirmation,[mbOk],0);
    end;
    {******************************}
  except
    on E: Exception do begin
      URollback;
      MessageDlg('자료 자료 변환하는데 실패하였습니다.'+#13+E.Message,mtConfirmation,[mbOk],0);
    end;
  end;
end;

procedure TfmDBConv.acCloseExecute(Sender: TObject);
begin
  Close;
end;

procedure TfmDBConv.acInsertExecute(Sender: TObject);
var sPRJCODE, sSql, sPartner : String;
begin
  pbDown.Position := 0;
  Application.ProcessMessages;

  if (cbFind.ItemIndex <= 0) then begin
    MessageDlg(' 프로젝트명을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;

  sPRJCODE := cbFind.Items[cbFind.ItemIndex];
  sPRJCODE := Copy(sPRJCODE, 1, Pos(':',sPRJCODE)-1);

  //conf 파일에서 거래처 쿼리 가져오기..
  sPartner := Read2Data(sPRJCODE,'partner');


  //자료변환하기
  if (MessageDlg(sPRJCODE+'거래처 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;
  sSql := 'SELECT  AMOUNT_KIND FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
  UOpenSQL(qyTmp, sSQl, [sPRJCODE]);
  try
    UStartTransaction;
    ConvTP2Billing(sPRJCODE, qyTmp.FieldByName('Amount_Kind').AsString, sPartner);
    UCommit;
    MessageDlg('거래처 자료 변환하는데 성공하였습니다.',mtConfirmation,[mbOk],0);
  except
    on E: Exception do begin
    URollback;
      MessageDlg('거래처 자료 변환하는데 실패하였습니다.'+#13+E.Message,mtConfirmation,[mbOk],0);
    end;
  end;
end;

procedure TfmDBConv.acPrintExecute(Sender: TObject);
var sPRJCODE, sSql,sAPPDATE : String;
begin

  if (cbFind.ItemIndex <= 0) then begin
    MessageDlg(' 프로젝트명을 선택하시고 다시 시도하세요.', mtConfirmation,[mbOK], 0);
    Exit;
  end;

  sPRJCODE := cbFind.Items[cbFind.ItemIndex];
  sPRJCODE := Copy(sPRJCODE, 1, Pos(':',sPRJCODE)-1);
  sAPPDATE := FormatDateTime('yyyymm',dtmAPP.Date);

  if (MessageDlg(sPRJCODE+' 자료를 변환하시겠습니까?', mtConfirmation,[mbYes,mbNo], 0)=mrNo) then
  begin
    Exit;
  end;

  try
    UStartTransaction;
    //금액 변환. 프로시져..
    uAmountConv.executeConvert(sPRJCODE,sAPPDATE);
    UCommit;
    MessageDlg('자료 변환하는데 성공하였습니다.',mtConfirmation,[mbOk],0);
    if (sPRJCODE='0005') then begin
      MessageDlg('프로젝트 코드가 [0005:ERP PRO]는 [MailBox 기본료]라는 항목명이'+#13+
                 ' [서비스 이용료]로 적용 되어집니다.',mtConfirmation,[mbOk],0);
    end;
  except
    on E: Exception do begin
      URollback;
      MessageDlg('자료 자료 변환하는데 실패하였습니다.'+#13+E.Message,mtConfirmation,[mbOk],0);
    end;
  end;
    {******************************}
end;

procedure TfmDBConv.acOpenExecute(Sender: TObject);
begin
  cbFind.ItemIndex := 0;
end;

procedure TfmDBConv.cbFindSelect(Sender: TObject);
begin
  acSearch.Enabled := false;
end;

procedure TfmDBConv.acConnectExecute(Sender: TObject);
var sPRJCODE,sID, sPasswd,sDataSource : String;
begin
  sPRJCODE := cbFind.Items[cbFind.ItemIndex];
  sPRJCODE := Copy(sPRJCODE, 1, Pos(':',sPRJCODE)-1);
  //Conf 파일 열기.
	sID := Read2Data(sPRJCODE, 'id');
  sPasswd :=Read2Data(sPRJCODE, 'passwd');
  sDataSource :=Read2Data(sPRJCODE, 'server');
  acSearch.Enabled := false;
  //프로젝트 DB 연결하기
  if (sDataSource = '') then begin
    MessageDlg(sPRJCODE+' 프로젝트가 '+ 'DBConf.ini 에 환경 설정 정보가 없습니다.', mtError,[mbOK], 0);
    Exit;
  end;
    try
    	DbConnect(dbETC, sDataSource, sID, sPasswd);
      acSearch.Enabled := true;
    except
      on E: Exception do begin
        MessageDlg(sPRJCODE+' 프로젝트가 '+ 'DBConf.ini 에 환경 설정 정보가 잘못되었습니다.', mtError,[mbOK], 0);
        acSearch.Enabled := false;
      end;
    end;

end;

end.
