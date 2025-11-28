unit AppUser;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List2, ImgList, ActnList, DB, Grids, DBGrids, ComCtrls,
  StdCtrls, ToolWin, ExtCtrls, DBTables;

type
  TfmUser = class(TfmList2)
    qyUser: TQuery;
    qyUserUSERID: TStringField;
    qyUserPASSWD: TStringField;
    qyUserUSER_PART: TStringField;
    qyUserUSER_NAME: TStringField;
    qyUserUSER_TEL: TStringField;
    qyUserUSER_EMAIL: TStringField;
    qyUserONLYMAKE: TStringField;
    updUser: TUpdateSQL;
    TS2: TTabSheet;
    tvMenu: TTreeView;
    qyMenu: TQuery;
    DBGrid1: TDBGrid;
    qyUserMenu: TQuery;
    dsUserMenu: TDataSource;
    qyUserMenuUSERID: TStringField;
    qyUserMenuITEMCODE: TStringField;
    qyUserMenuAUTHORIZE: TStringField;
    qyUserMenuITEMNAME: TStringField;
    Panel3: TPanel;
    ToolBar3: TToolBar;
    ToolButton7: TToolButton;
    ToolButton10: TToolButton;
    acAdd: TAction;
    acSubtract: TAction;
    updUserMenu: TUpdateSQL;
    qyUserAUT_10: TStringField;
    qyUserAUT_20: TStringField;
    qyUserAUT_30: TStringField;
    qyUserPRJCODE: TStringField;
    qyUserPRJNAME: TStringField;
    qyUserTPNAME: TStringField;
    qyUserTPCODE: TStringField;
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acSearchExecute(Sender: TObject);
    procedure TS2Show(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acSubtractExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmUser: TfmUser;

implementation
uses BillingUtil,UserIn, MAIN;

{$R *.dfm}

procedure TfmUser.acInsertExecute(Sender: TObject);
begin
  inherited;
  if (qyUser.Active) then begin
    fmUserIn := TfmUserIn.Create(Self);
    qyUser.Insert;
    qyUser.FieldValues['ONLYMAKE'] := '1';
    fmUserIn.ShowModal;
  end;
end;

procedure TfmUser.acModifyExecute(Sender: TObject);
begin
  inherited;
  if (qyUser.Active) and (qyUser.RecordCount>0) then begin
    fmUserIn := TfmUserIn.Create(Self);
    qyUser.Edit;
    fmUserIn.ShowModal;
  end;

end;

procedure TfmUser.acDeleteExecute(Sender: TObject);
begin
  inherited;
  if (qyUser.Active) and (qyUser.RecordCount>0) then begin
    Case pcMain.ActivePageIndex of
      0 : begin
          if (qyUser.Active) and (qyUser.RecordCount > 0) then begin
            if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
              try
                qyUser.Delete;
                qyUser.ApplyUpdates;
              except
                MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
                qyUser.CancelUpdates;
              end;
            end;
          end;
      end;
      1 : begin
      end;
    end;
    acSearchExecute(sender);
  end;

end;

procedure TfmUser.acSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'SELECT * FROM B2BUSER ';
  sCondi := ' WHERE ';
  Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + ' USERID like '''+Trim(edFind.Text)+'%''';
    end;
    2 : begin
      sCondi := sCondi + ' USER_NAME like '''+Trim(edFind.Text)+'%''';
    end;
    else begin
      sCondi :='';
    end;
  end;
  With qyUser do
  begin
    close;
    SQL.Text := sSql + sCondi;
    Open;
  end;
  qyMenu.close;
  qyMenu.SQL.Text := 'SELECT * FROM B2BMENU ORDER BY ITEMCODE';
  qyMenu.Open;

end;

procedure TfmUser.TS2Show(Sender: TObject);
var sTmpCode,sTmpName:String;
    node_ : TTreeNode;
begin
  inherited;
  node_ := nil;
  tvMenu.Items.Clear;
  tvMenu.Items.BeginUpdate;
  if (qyMenu.active) then begin
    qyMenu.First;
    while (not qyMenu.eof) do begin
      sTmpCode := qyMenu.FieldByName('ITEMCODE').AsString;
      sTmpName := qyMenu.FieldByName('ITEMNAME').AsString;
      if (sTmpName <> '-') then begin
        if (Copy(sTmpCode,3,2)='00') then begin
          node_ := tvMenu.Items.Add(nil, sTmpCode+':'+sTmpName);
        end else begin
          tvMenu.Items.AddChild(node_, sTmpCode+':'+sTmpName);
        end;
      end;
      qyMenu.next;
    end;
  end;
  tvMenu.Items.EndUpdate;
  qyUserMenu.Close;
  qyUserMenu.Open;
end;

procedure TfmUser.acAddExecute(Sender: TObject);
var node :TTreeNode;
  sCode, sName : String;
begin
  node := tvMenu.Selected;
  try
    sCode := Copy(node.Text,1,Pos(':',node.Text)-1);
    sName := Copy(node.Text,Pos(':',node.Text)+1,Length(node.text));
    if (qyUserMenu.Locate('USERID;ITEMCODE',VarArrayOf([  qyUser.FieldValues['USERID'],sCode]),[loCaseInsensitive]) ) then  begin
      MessageDlg('이미 권한이 부여된 메뉴입니다.',mtConfirmation,[mbOk],0);
      Exit;
    end;
    qyUserMenu.Insert;
    qyUserMenu.FieldValues['USERID'] := qyUser.FieldValues['USERID'];
    qyUserMenu.FieldValues['ITEMCODE'] := sCode;
    qyUserMenu.FieldValues['ITEMNAME'] := sNAME;
    qyUserMenu.FieldValues['AUTHORIZE'] := 'R';
    qyUserMenu.Post;
    qyUserMenu.ApplyUpdates;
  except
    qyUserMenu.CancelUpdates;
  end;
  qyUserMenu.CommitUpdates;
  qyUserMenu.Close;
  qyUserMenu.Open;
end;

procedure TfmUser.acSubtractExecute(Sender: TObject);
begin
  try
    if (qyUserMenu.Active) and (qyUserMenu.RecordCount > 0) then begin
      qyUserMenu.Delete;
    end;
  except
    qyUserMenu.CancelUpdates;
  end;
  qyUserMenu.CommitUpdates;
  qyUserMenu.Close;
  qyUserMenu.Open;
end;

procedure TfmUser.FormCreate(Sender: TObject);
begin
  inherited;
  pcMain.ActivePageIndex := 0;
end;

procedure TfmUser.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
    fmMain.sMenu1 := fmMain.getAut(fmMain.sUserId,'01');
    fmMain.sMenu2 := fmMain.getAut(fmMain.sUserId,'02');
    fmMain.sMenu3 := fmMain.getAut(fmMain.sUserId,'03');

end;

end.
