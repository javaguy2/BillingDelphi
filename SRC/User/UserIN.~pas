unit UserIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, StdCtrls, Mask, DBCtrls, ImgList, ActnList, ComCtrls,
  ToolWin, ExtCtrls, DB, DBTables;

type
  TfmUserIn = class(TfmInput)
    Label1: TLabel;
    deUser: TDBEdit;
    Label2: TLabel;
    dePass: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    Label8: TLabel;
    acDual: TAction;
    qyTmp: TQuery;
    DBRadioGroup1: TDBRadioGroup;
    edPass: TEdit;
    GroupBox1: TGroupBox;
    Label9: TLabel;
    dePrjCode: TDBEdit;
    dePrjName: TDBEdit;
    ToolBar3: TToolBar;
    ToolButton4: TToolButton;
    Label10: TLabel;
    deTpCode: TDBEdit;
    deTpName: TDBEdit;
    ToolBar4: TToolBar;
    ToolButton5: TToolButton;
    acPrjCode: TAction;
    acTpCode: TAction;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acDualExecute(Sender: TObject);
    procedure acPrjCodeExecute(Sender: TObject);
    procedure acTpCodeExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmUserIn: TfmUserIn;

implementation
uses AppUser,BillingUtil, prjList, ZipList, TpList;
{$R *.dfm}

procedure TfmUserIn.asSaveExecute(Sender: TObject);
var sSql : String;
begin
  if (trim(edPass.Text) <>'') and (edPass.Text <> dePass.Text) then begin
    MessageDlg('입력하신 비밀번호와  비밀번호 확인의 값이 틀립니다.'+#13+'다시 입력하세요',mtConfirmation,[mbOK],0);
    fmUser.qyUser.FieldValues['USERID'] :='';
    edPass.Text:='';
    Exit;
  end;
  UStartTransaction;
  with fmUser.qyUser do begin
    try
      if (state = dsInsert) then begin
        sSql :='SELECT USERID FROM B2BUSER WHERE USERID=:USERID';
        UOpenSql(qyTmp,sSql,[FieldValues['USERID']]);
        if (qyTmp.RecordCount > 0 ) then begin
          MessageDlg('이미 사용중인 ID 입니다. 다른 ID로 바꾸어서 입력하세요.',mtConfirmation,[mbOK],0);
          Exit
        end;
      end;
      Post;
      ApplyUpdates;
      UCommit;
    except
      CancelUpdates;
      MessageDlg('데이타를 저장 중 오류가 발생했습니다.'+#13+'다시 입력하여 주세요',mtConfirmation,[mbOK],0);
      URollback;
    end;
  end;
  Close;

end;

procedure TfmUserIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
    fmUser.qyUser.Cancel;
  except
    fmUser.qyUser.CancelUpdates;
  end;
  Close;

end;

procedure TfmUserIn.acDualExecute(Sender: TObject);
var sSql : String;
begin
  inherited;
  sSql :='SELECT USERID FROM B2BUSER WHERE USERID=:USERID';
  UOpenSql(qyTmp,sSql,[deUser.Text]);
  if (qyTmp.RecordCount > 0 ) then begin
    MessageDlg('이미 사용중인 ID 입니다. 다른 ID로 바꾸어서 입력하세요.',mtConfirmation,[mbOK],0);
  end  else begin
    MessageDlg('사용 가능한 ID입니다.',mtConfirmation,[mbOK],0);
  end;

end;

procedure TfmUserIn.acPrjCodeExecute(Sender: TObject);
var
    sTmp : String;
begin
  inherited;
  fmPRJList := TfmPRJList.Create(Application);
  with fmPRJList do begin
    fMetaRec.stField.CommaText :='PRJCODE,PRJNAME';
    if (Trim(dePrjCode.Text)='') then begin
      cbFind.ItemIndex := 1;
      //우편번호는 많으니까. 오픈하지 말구 조회하라구 하자.
    end else begin
      cbFind.ItemIndex := 1;
      edFind.Text := Trim(dePRJCode.Text);
      acSearchExecute(self);
    end;
    sTmp := '';
    if (ShowModal = mrOK) then begin
      dePRJCode.Field.AsString :=fMetaRec.stResult.Strings[0];
      dePRJNAME.Field.AsString := fMetaRec.stResult.Strings[1];
    end;
  end;
end;

procedure TfmUserIn.acTpCodeExecute(Sender: TObject);
var
    sTmp : String;
begin
  inherited;
  fmTPList := TfmTPList.Create(Application);
  with fmTPList do begin
    fMetaRec.stField.CommaText :='TPCODE,TPNAME';
    if (Trim(deTPCode.Text)='') then begin
      cbFind.ItemIndex := 1;
      //우편번호는 많으니까. 오픈하지 말구 조회하라구 하자.
    end else begin
      cbFind.ItemIndex := 1;
      edFind.Text := Trim(deTPCode.Text);
      acSearchExecute(self);
    end;
    sTmp := '';
    if (ShowModal = mrOK) then begin
      deTPCode.Field.AsString :=fMetaRec.stResult.Strings[0];
      deTPNAME.Field.AsString := fMetaRec.stResult.Strings[1];
    end;
  end;
end;

end.
