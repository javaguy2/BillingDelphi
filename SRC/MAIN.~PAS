unit MAIN;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, Menus,
  StdCtrls, Dialogs, Buttons, Messages, ExtCtrls, ComCtrls, StdActns,
  ActnList, ToolWin, ImgList, DB, DBTables, jpeg;

type
  TfmMain = class(TForm)
    mmMenu: TMainMenu;
    File1: TMenuItem;
    Window1: TMenuItem;
    N1: TMenuItem;
    FileExitItem: TMenuItem;
    Edit1: TMenuItem;
    StatusBar: TStatusBar;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    B2B1: TMenuItem;
    About1: TMenuItem;
    myBil: TDatabase;
    N7: TMenuItem;
    N9: TMenuItem;
    N8: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    qyTmp: TQuery;
    N6: TMenuItem;
    ERP1: TMenuItem;
    N13: TMenuItem;
    procedure About1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure FileExitItemClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure N8Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure B2B1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure ERP1Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
  private
    { Private declarations }
    BMPS : TBitmap;
    FClientInstance:TFarProc; //                        <- 추가
    FPrevClientProc:TFarProc; //                        <- 추가
    Function FindMDIChild(fmName: String):Boolean;
    procedure ClientWndProc(Var Message:TMessage);//-추가
    //권한이 있으면 true, 없으면 false
    function CheckAut(s1:String) : boolean;
		procedure writeCaption(Sender:TObject);
  public
    { Public declarations }
    sUserID : String;
    sPrjCode : String;
    sTpCode : String;
    bAdmin : boolean;
    sMenu1 : String;
    sMenu2 : String;
    sMenu3 : String;
    ExePath : String;
    //유저별 권한설정 가져와서 권한 할당하기
    function getAut(sID, sCode:String):String;
  end;

var
  fmMain: TfmMain;

implementation

{$R *.dfm}

uses about, List, TpList, prjList, ZipList, order, taxlist, Conv2,
  prtMisu, AppUser,BillingUtil, prtRep01, DBConv, docList;

Function TfmMain.FindMDIChild(fmName: String):Boolean;
var tmp : TComponent;
begin
  tmp := FindComponent(fmName);
  if tmp = nil then
    result := false
  else begin
    TForm(tmp).BringToFront;
    result := true;
  end;
end;

procedure TfmMain.About1Click(Sender: TObject);
begin
  AboutBox := TAboutBox.Create(Application);
  AboutBox.ShowModal;
end;

procedure TfmMain.N3Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmTpList')) then begin
    if CheckAut(sMenu3[TMenuItem(Sender).Tag]) then begin
    	writeCaption( Sender);
      fmTpList := TfmTpList.Create(Self);
      fmTpList.FormStyle := fsMdiChild;
    end;
  end;
end;

procedure TfmMain.FileExitItemClick(Sender: TObject);
begin
  CLOSE();
end;

procedure TfmMain.N2Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmPrjList')) then begin
    if CheckAut(sMenu3[TMenuItem(Sender).Tag]) then begin
    	writeCaption( Sender);
      fmPrjList := TfmPrjList.Create(Self);
      fmPrjList.FormStyle := fsMdiChild;
    end;
  end;
end;

procedure TfmMain.N12Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmZipList')) then begin
    if (CheckAut(sMenu3[TMenuItem(Sender).Tag]) ) then begin
    	writeCaption( Sender);
      fmZipList := TfmZipList.Create(Self);
      fmZipList.FormStyle := fsMdiChild;
    end;
  end;

end;

procedure TfmMain.N9Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmOrder')) then begin
    if (CheckAut(sMenu2[TMenuItem(Sender).Tag]) ) then begin
    	writeCaption( Sender);
      fmOrder := TfmOrder.Create(Self);
      fmOrder.FormStyle := fsMdiChild;
    end;
  end;

end;

procedure TfmMain.FormCreate(Sender: TObject);
begin
  sUserID := 'ironseo';
  sPrjCode := '0000';
  sTpCode := '00000';
  sMenu1 :='000000000000000000000000000000';
  sMenu2 :='000000000000000000000000000000';
  sMenu3 :='000000000000000000000000000000';
  ExePath := ExtractFilePath(Application.ExeName);
  BMPS := TBitmap.Create;
  BMPS.LoadFromFile('Billing.BMP');
  FClientInstance := MakeObjectInstance(ClientWndProc);
  FPrevClientProc := Pointer(GetWindowLong(ClientHandle, GWL_WNDPROC));
  SetWindowLong(ClientHandle, GWL_WNDPROC, LongInt(FClientInstance));
  try
//    ssDb.Open;
  except
    ShowMessage('DB서버에 연결을 하지 못했습니다.'+#13+'잠시 후에 다시 실행하여 주세요');
    exit;
  end;
  try
  myBil.Open;
  except
    ShowMessage('DB서버에 연결을 하지 못했습니다.'+#13+'잠시 후에 다시 실행하여 주세요');
  end;

end;

procedure TfmMain.FormClose(Sender: TObject; var Action: TCloseAction);
var i : integer;
begin
  for i := 0 to MDIChildCount -1 do begin
    MDIChildren[i].Close;
  end;
  myBil.Close;
//  ssDb.Close;
  Action := caFree;
end;

procedure TfmMain.N8Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmTax')) then begin
    if (CheckAut(sMenu2[TMenuItem(Sender).Tag])) then begin
    	writeCaption( Sender);
      fmTax := TfmTax.Create(Self);
      fmTax.FormStyle := fsMdiChild;
    end;
  end;

end;

procedure TfmMain.N11Click(Sender: TObject);
begin
  if (CheckAut(sMenu1[TMenuItem(Sender).Tag]) )then begin
    	writeCaption( Sender);
    fmDBConv := TfmDBConv.Create(Self);
    fmDBConv.ShowModal;
  end;
end;



procedure TfmMain.N10Click(Sender: TObject);
begin
  if  CheckAut(sMenu2[TMenuItem(Sender).Tag]) then begin
    	writeCaption( Sender);
    fmPrtMisu := TfmPrtMisu.Create(Self);
    fmPrtMisu.ShowModal;
  end;
end;

procedure TfmMain.ClientWndProc(Var Message:TMessage);
var
 Mydc : hDC;
begin
    with Message do
      case Msg of
        WM_ERASEBKGND :
          begin
            MyDC := TWMEraseBKGND(Message).DC;
            BitBlt(MyDC, 0, 0, fmMain.ClientWidth, fmMain.ClientHeight,
                               BMPS.Canvas.Handle, 0, 0, srccopy	);
            Result := 1;
          end;
        else
          Result := CallWindowProc(FPrevClientProc, ClientHandle, Msg, wParam
, lParam);
    end;
end;

procedure TfmMain.B2B1Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmUser')) then begin
    if (CheckAut(sMenu3[TMenuItem(Sender).Tag])) then begin
    	writeCaption( Sender);
      fmUser := TfmUser.Create(Self);
      fmUser.FormStyle := fsMdiChild;
    end;
  end;
end;

procedure TfmMain.FormActivate(Sender: TObject);
var sSql : String;
begin
//  if (ParamCount = 3) and (ParamStr(1)='Billing') then begin
//    sUserID := ParamStr(2);
    Caption := 'B2BInternet Billing System' +'['+sUserID+']';
//  if ParamStr(0) <> ''then begin
    sSql := 'SELECT * FROM B2BUSER WHERE USERID=:USERID';
    UOpenSQL(qyTmp, sSql,[sUserID]);
    sPrjCode := qyTmp.FieldByName('PRJCODE').AsString;
    sTpCode := qyTmp.FieldByName('TPCODE').AsString;
    bAdmin := qyTmp.FieldByName('ONLYMAKE').AsString='0';//전부다 보기
    sMenu1 := getAut(sUserId,'01');
    sMenu2 := getAut(sUserId,'02');
    sMenu3 := getAut(sUserId,'03');
//  end else begin
//    Close;
//    exit;
//  end;
end;

procedure TfmMain.writeCaption(Sender:TObject);
var title : String;
begin
	title := TMenuItem(Sender).Caption;
  title := Copy(title, 1, Pos('(',title)-1);
  Caption := 'B2BInternet Billing System : ' + title +' ['+sUserID+']';
end;
//유저별 권한설정 가져와서 권한 할당하기
function TfmMain.getAut(sID, sCode:String):String;
var sSql : String;
begin
  sSql := 'SELECT SUBSTR(ITEMCODE,3,2) ITEMCODE FROM B2BUSERMENU WHERE USERID=:USERID AND ITEMCODE LIKE :ITEMCODE';
  UOpenSQL(qyTmp, sSql,[sUserID,sCode+'%']);
  qyTmp.first;
  result :='111111111111111111111111111111';
  //**Result :='000000000000000000000000000000';
  while (not qyTmp.eof) do begin
    Result[qyTmp.FieldByName('ITEMCODE').AsInteger] := '1';
    qyTmp.Next;
  end;
end;

//권한이 있으면 true, 없으면 false
function TfmMain.CheckAut(s1:String) : boolean;
var n1 : integer;
begin
  n1 := StrToInt(s1);
  result := (n1 and 1)=1;
  if Not result then
    MessageDlg('이 메뉴를 사용할 권한이 없습니다.',mtConfirmation,[mbOK],0);
end;

procedure TfmMain.N6Click(Sender: TObject);
begin
  if  CheckAut(sMenu2[TMenuItem(Sender).Tag]) then begin
    	writeCaption( Sender);
    fmRep01 := TfmRep01.Create(Self);
    fmRep01.ShowModal;
  end;
end;

procedure TfmMain.ERP1Click(Sender: TObject);
begin
  if  CheckAut(sMenu1[TMenuItem(Sender).Tag]) then begin
    	writeCaption( Sender);
    fmConv := TfmConv.Create(Self);
    fmConv.ShowModal;
  end;
end;

procedure TfmMain.N13Click(Sender: TObject);
begin
  if (Not FindMDIChild('fmDocList')) then begin
    if  CheckAut(sMenu1[TMenuItem(Sender).Tag]) then begin
      writeCaption( Sender);
      fmDocList := TfmDocList.Create(Self);
      fmDocList.FormStyle := fsMdiChild;
    end;
  end;
end;

end.
