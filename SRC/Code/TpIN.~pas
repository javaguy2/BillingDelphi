unit TpIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, StdCtrls, Mask, DBCtrls, DB, ComCtrls, DBTables, ImgList,
  ActnList, ToolWin, ExtCtrls, Buttons;

type
  TfmTpIn = class(TfmInput)
    imgFind: TImageList;
    acFind: TActionList;
    acZipCode: TAction;
    acRecvZip: TAction;
    dsPrj: TDataSource;
    qyPrj: TQuery;
    pcMain: TPageControl;
    ts1: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    deAddr: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    deZipCode: TDBEdit;
    deRecvZip: TDBEdit;
    deRecvAddr: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolBar3: TToolBar;
    ToolBar4: TToolBar;
    ToolButton5: TToolButton;
    dblPRJCODE: TDBLookupComboBox;
    ts2: TTabSheet;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label20: TLabel;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    DBRadioGroup1: TDBRadioGroup;
    qyTmp: TQuery;
    edLastTpCode: TEdit;
    Label21: TLabel;
    Label22: TLabel;
    DBEdit1: TDBEdit;
    Label23: TLabel;
    Label24: TLabel;
    DBEdit8: TDBEdit;
    procedure doONExit(Sender: TObject);
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure acZipCodeExecute(Sender: TObject);
    procedure acRecvZipExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTpIn: TfmTpIn;

implementation
uses tplist, ZipList, List, BillingUtil;
{$R *.dfm}

procedure TfmTpIn.asSaveExecute(Sender: TObject);
var sSql,sPrjCode : String;
    bAppend : Boolean;
begin
  inherited;
  //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
  if (fmTpList.cbPrj.ItemIndex > -1) then  begin
    sPrjCode := fmTpList.cbPrj.Items[fmTpList.cbPrj.ItemIndex];
    sPrjCode := Copy(sPrjCode, 1, Pos(':',sPrjCode)-1);
    if (sPrjCode <> fmTpList.qyTp.FieldByName('PRJCODE').AsString) then begin
      MessageDlg('프로젝트 코드가 리스트에서 조회한 코드와 맞지 않습니다.',mtConfirmation,[mbOK],0);
      exit;
    end;
  end;
  with fmTpList.qyTp do begin
    UStartTransaction;
    try
      bAppend :=(State=dsInsert);
      Post;
      ApplyUpdates;
      if (bAppend) then begin
          //B2BPRJ_AMOUNT (요금정책) 카피하기
          sSql := 'INSERT INTO B2BTP_AMOUNT  '
                + ' SELECT PRJCODE, :TPCODE TPCODE, SERIALNO, NQTY, APP_AMOUNT FROM B2BPRJ_AMOUNT '
                + ' WHERE PRJCODE =:PRJCODE ';
          UExecSQL(qyTmp, sSql, [FieldValues['TPCODE'],FieldValues['PRJCODE']]);

      end;
      UCommit;
    except
      URollback;
      CancelUpdates;
      MessageDlg('코드가 중복되어 저장할 수 없습니다.',mtConfirmation,[mbOK],0);
    end;
   CommitUpdates;
  end;
  Close;
end;

procedure TfmTpIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
    fmTpList.qyTp.Cancel;
  except
    fmTpList.qyTp.CancelUpdates;
  end;
  Close;
end;

procedure TfmTpIn.FormCreate(Sender: TObject);
var sSql : String;
begin
  inherited;
  UOpenSql(qyPrj,'SELECT * FROM B2BPRJ WHERE PRJCODE > '' ''',[]);
  sSql := 'SELECT MAX(TPCODE) TPCODE FROM B2BTP WHERE PRJCODE=:PRJCODE';
  UOpenSQL(qyTmp, sSql, [qyPrj.FieldValues['PRJCODE']]);
  if ( qyTmp.FieldValues['TPCODE']=null) then
    edLastTpCode.Text := '00000'
  else
    edLastTpCode.Text := qyTmp.FieldValues['TPCODE'];
  pcMain.ActivePageIndex := 0;
end;

procedure TfmTpIn.acZipCodeExecute(Sender: TObject);
var i : integer;
    sTmp : String;
begin
  inherited;
  fmZipList := TfmZipList.Create(Application);
  with fmZipList do begin
    fMetaRec.stField.CommaText :='ZIPCODE,SIDO,GUGUN,DONG,RI,ST_BUNJI,ED_BUNJI';
    if (Trim(deZipCode.Text)='') then begin
      cbFind.ItemIndex := 4;
      //우편번호는 많으니까. 오픈하지 말구 조회하라구 하자.
    end else begin
      cbFind.ItemIndex := 1;
      edFind.Text := Trim(deZipCode.Text);
      acSearchExecute(self);
    end;
    sTmp := '';
    if (ShowModal = mrOK) then begin
      for i := 1 to fMetaRec.stResult.Count -1 do begin
        sTmp := sTmp + fMetaRec.stResult.Strings[i]+' ';
      end;
      deZipCode.Field.AsString :=StringReplace(fMetaRec.stResult.Strings[0],'-','',[rfReplaceAll]);
      deAddr.Field.AsString := Trim(sTmp);
    end;
  end;

end;

procedure TfmTpIn.acRecvZipExecute(Sender: TObject);
var i : integer;
    sTmp : String;
begin
  inherited;
  fmZipList := TfmZipList.Create(Application);
  with fmZipList do begin
    fMetaRec.stField.CommaText :='ZIPCODE,SIDO,GUGUN,DONG,RI,ST_BUNJI,ED_BUNJI';
    if (Trim(deRecvZip.Text)='') then begin
      cbFind.ItemIndex := 4;
      //우편번호는 많으니까. 오픈하지 말구 조회하라구 하자.
    end else begin
      cbFind.ItemIndex := 1;
      edFind.Text := Trim(deRecvZip.Text);
      acSearchExecute(self);
    end;
    sTmp := '';
    if (ShowModal = mrOK) then begin
      for i := 1 to fMetaRec.stResult.Count -1 do begin
        sTmp := sTmp + fMetaRec.stResult.Strings[i]+' ';
      end;
      deRecvZip.Field.AsString :=StringReplace(fMetaRec.stResult.Strings[0],'-','',[rfReplaceAll]);
      deRecvAddr.Field.AsString := Trim(sTmp);
    end;
  end;

end;

procedure TfmTpIn.doONExit(Sender: TObject);
begin
  if (Sender = dblPRJCODE) then begin
    fmTpList.qyTp.FieldValues['Def_Amount'] := qyPrj.FieldValues['Def_Amount'];
    fmTpList.qyTp.FieldValues['As_Amount'] := qyPrj.FieldValues['As_Amount'];
    fmTpList.qyTp.FieldValues['Amount_Kind'] := qyPrj.FieldValues['Amount_Kind'];
  end else begin
    FormOnUExit(Sender);
  end;
end;

end.
