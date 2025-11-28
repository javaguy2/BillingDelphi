unit FTPcopy;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IdIntercept, IdLogBase, IdLogDebug, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdFTP, StdCtrls, ExtCtrls, ComCtrls,
  ImgList, ActnList, ToolWin,IdException;

type
  TfmFTPCopy = class(TForm)
    IdFTP: TIdFTP;
    logDebug: TIdLogDebug;
    stbar: TStatusBar;
    pnTop: TPanel;
    lbContent: TLabel;
    lbContent2: TLabel;
    Panel2: TPanel;
    Bevel1: TBevel;
    Label1: TLabel;
    lbfileName: TLabel;
    lbFileSize: TLabel;
    lbRcvTime: TLabel;
    lbBpsTime: TLabel;
    pbDown: TProgressBar;
    BpsTime: TTimer;
    run: TTimer;
    acList: TActionList;
    acSubtract: TAction;
    imgBtn2: TImageList;
    ToolBar3: TToolBar;
    ToolButton10: TToolButton;
    procedure logDebugLogItem(ASender: TComponent; var AText: String);
    procedure IdFTPStatus(axSender: TObject; const axStatus: TIdStatus;
      const asStatusText: String);
    procedure FormCreate(Sender: TObject);
    procedure getFTP;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BpsTimeTimer(Sender: TObject);
    procedure runTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bcloseClick(Sender: TObject);
    procedure IdFTPWork(Sender: TObject; AWorkMode: TWorkMode;
      const AWorkCount: Integer);
    procedure IdFTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode;
      const AWorkCountMax: Integer);
    procedure IdFTPWorkEnd(Sender: TObject; AWorkMode: TWorkMode);
    procedure IdFTPDisconnected(Sender: TObject);
    procedure acSubtractExecute(Sender: TObject);
  private
    { Private declarations }
    AbortTransfer: Boolean;
    TransferrignData: Boolean;
    BytesToTransfer: LongWord;
    nBpsEnd,nBpsStart : Longword;
  public
    FTPID, FTPPWD, SIP,SDIR,SFile,CDIR,CFILE :String;
    SPORT : Integer;
    { Public declarations }
  end;

var
  fmFTPCopy: TfmFTPCopy;

implementation
{$R *.DFM}


procedure TfmFTPCopy.logDebugLogItem(ASender: TComponent;
  var AText: String);
begin
  Application.ProcessMessages;
end;


procedure TfmFTPCopy.IdFTPStatus(axSender: TObject; const axStatus: TIdStatus;
  const asStatusText: String);
begin
  Stbar.SimpleText := asStatusText;
end;

procedure TfmFTPCopy.FormCreate(Sender: TObject);
begin
  LogDebug.Active := true;
  FTPID	  := 'dkedi';
  FTPPWD  := 'dktest';
  SIP    	:= '211.37.210.124';
  SPORT	  := 21;
  SDIR    := '/user/dkedi/webapps/activeX';
  SFILE   := 'CUSDEC929PRJ.cab';//'MYBIZ.zip';
  CDIR    := 'C:\TEMP';
  CFILE   := 'CUSDEC929PRJ.cab';//+SvrFileName;
end;

procedure TfmFTPCopy.getFTP;
begin
  with IdFTP do begin
    try
      if not Connected then begin
        User 		  := FTPID;
        Password  := FTPPWD;
        Host 		  := SIP;
        Port 		  := SPORT;
        Connect;
        ChangeDir(SDIR);
      end;
      if not Connected then begin
        MessageDlg('FTP접속에 실패하였습니다.'+#13+'잠시 후에 다시 접속하여 주십시오',mtWarning,[mbOK],0);
        exit;
      end;
      BytesToTransfer := 0;
      lbFileName.Caption := SFILE;
      //다운로드할때 파일 타입 지정..
      TransferType := ftBinary;
      //다운로드할 파일의 크기 설정..
      BytesToTransfer := Size(SFILE);
      //다운로드하기..(가져올 서버 화일의 이름,저장할 화일의 경로,이름,확장자 전부 포함,true);
      Get(SFILE, CFILE, true);
    except
      on E: EidProtocolReplyError do begin
        MessageDlg('파일 전송을 중지하였습니다.',mtWarning,[mbOK],0);
      end;
    else
      MessageDlg('파일 전송 중에 오류가 발생하였습니다.'+#13+'잠시 후에 다시 접속하여 주십시오',mtWarning,[mbOK],0);
    end;
  end;
end;

procedure TfmFTPCopy.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  IdFTP.Quit;
  IdFTP.Disconnect;
end;

procedure TfmFTPCopy.FormClose(Sender: TObject; var Action: TCloseAction);
begin
	Action := CaFree;
end;

procedure TfmFTPCopy.BpsTimeTimer(Sender: TObject);
var nBps,nRemind : Extended;
   nSec :integer;
begin
  //lbBpsTime 수신속도
  //lbRcvTime 남은 시간
	nBpsEnd := pbDown.Position;
  //0으로 나눠지면 안되니까
  if (nBpsEnd - nBpsStart) > 0 then begin
     nBps := (nBpsEnd - nBpsStart) / 1024 /BpsTime.Interval*1000 ;
     nBps := StrToFloat(ForMatFloat('#####00.0',nBps));
     nRemind := ((BytesToTransfer - nBpsEnd)/ 1024) / nBps;
     nRemind := StrToFloat(ForMatFloat('######0',nRemind));
     lbBpsTime.Caption := '[ 전송속도 : '+FormatFloat('###,##0.0',nBps)+'K ]';
     if nRemind > 60 then begin
     	nSec := StrToint(FormatFloat('######0',nRemind));
     	nSec := nSec mod 60;
	     	lbRcvTime.Caption := '[ 남은시간 : '+FormatFloat('###,###',(nRemind / 60))+'분'+FormatFloat('00',nSec)+'초 ]';
     end else begin
	     	lbRcvTime.Caption := '[ 남은시간 : '+FormatFloat('###,##0',nRemind)+'초 ]';
     end;
     nBpsStart :=0;
     nBpsEnd :=0;
  end;
  Bpstime.Enabled :=false;

end;

procedure TfmFTPCopy.runTimer(Sender: TObject);
begin
	run.Enabled := False;
	getFTP;
  Close;
end;

procedure TfmFTPCopy.FormShow(Sender: TObject);
begin
	run.Enabled := true;
end;

procedure TfmFTPCopy.bcloseClick(Sender: TObject);
begin
  ModalResult := mrNo;
  AbortTransfer := true;
end;

procedure TfmFTPCopy.IdFTPWork(Sender: TObject; AWorkMode: TWorkMode;
  const AWorkCount: Integer);
Var
  S: String;
begin
  if BytesToTransfer > 0 then S := '/'+FormatFloat('#,##0',BytesToTransfer)+']'
  else S := '.';
  case AWorkMode of
    wmRead: lbFileSize.Caption  := '[' + FormatFloat('#,##0',AWorkCount) + S;
    wmWrite: lbFileSize.Caption := '[' + FormatFloat('#,##0',AWorkCount) + S;
  end;

  pbDown.Position := aWorkCount;
  Application.ProcessMessages;

  //초당 다운 받는 속도를 체크
  if Not BpsTime.Enabled then begin
	  nBpsStart := pbDown.Position;
    nBpsEnd :=0;
    Bpstime.Enabled := true;
  end;
  StBar.SimpleText := FormatFloat('#,##0',AWorkCount) + 'Byte 전송 중';
  //사용자가 중지 요청 하였으면..중지..
  if AbortTransfer then IdFTP.Abort;
  AbortTransfer := false;

end;

procedure TfmFTPCopy.IdFTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode;
  const AWorkCountMax: Integer);
begin
  StBar.SimpleText := '전송 시작';
  TransferrignData := true;
  AbortTransfer := false;
  pbDown.Max := BytesToTransfer;
  pbDown.Min := 0;
end;

procedure TfmFTPCopy.IdFTPWorkEnd(Sender: TObject; AWorkMode: TWorkMode);
begin
  StBar.SimpleText := '전송 완료';
  BpsTime.Enabled := false;
  BytesToTransfer := 0;
  TransferrignData := false;
end;

procedure TfmFTPCopy.IdFTPDisconnected(Sender: TObject);
begin
  StBar.SimpleText := '연결해제';
end;
procedure TfmFTPCopy.acSubtractExecute(Sender: TObject);
begin
  if (MessageDlg('파일을 수신 중입니다.'+#13+'그래도 중지하시겠습니까?',mtWarning,[mbYes,mbNo],0)=mrYes) then begin
    AbortTransfer := true;
  end;
end;

end.

