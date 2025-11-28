unit TaxIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls, DB, DBTables;

type
  TfmTaxIn = class(TfmInput)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    deMakeDate: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    dsTp: TDataSource;
    qyTp: TQuery;
    qyPrj: TQuery;
    dsPrj: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    dtpMake: TDateTimePicker;
    qyTmp: TQuery;
    Label23: TLabel;
    DBEdit20: TDBEdit;
    Label24: TLabel;
    DBEdit21: TDBEdit;
    Label25: TLabel;
    DBEdit22: TDBEdit;
    Label26: TLabel;
    DBEdit23: TDBEdit;
    Label27: TLabel;
    Label28: TLabel;
    DBEdit25: TDBEdit;
    Label29: TLabel;
    DBEdit26: TDBEdit;
    DBRadioGroup1: TDBRadioGroup;
    Label4: TLabel;
    DBEdit3: TDBEdit;
    Label22: TLabel;
    DBEdit19: TDBEdit;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBEdit1Exit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dtpMakeChange(Sender: TObject);
    procedure DBLookupComboBox2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmTaxIn: TfmTaxIn;

implementation
uses  MAIN,billingUtil, taxlist;
{$R *.dfm}

procedure TfmTaxIn.asSaveExecute(Sender: TObject);
var
    nTmpKey : Array [0..1] of Integer;
begin
  inherited;

  with fmTax.qyTax do begin
    UStartTransaction;
    try
      FieldValues['UserID'] := fmMain.sUserID;
      //DCDATE, DMDATE는 updOrder의 insertsql,modifysql에 sysdate함수로 있슴.
      if (state = dsInsert) then begin
        //발행월이 프로젝트에 있는 거 보다 작으면 발행되어진 데이타에서 MAX값으로 추출..
        UGetTaxNKey(qyTmp,FieldValues['APP_DATE'],FieldValues['TP_PRJCODE'],nTmpKey);
        FieldValues['SERIALNO1'] := nTmpKey[0];
        FieldValues['SERIALNO2'] := nTmpKey[1];
      end;
      Post;
      ApplyUpdates;
      UCommit;
    except
      CancelUpdates;
      URollback;
      MessageDlg('저장중에 오류가 발생하였습니다.',mtConfirmation,[mbOK],0);
    end;
    CommitUpdates;
  end;
  Close;

end;

procedure TfmTaxIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
      fmTax.qyTax.Cancel;
  except
    fmTax.qyTax.CancelUpdates;
  end;
  Close;

end;

procedure TfmTaxIn.FormCreate(Sender: TObject);
begin
  inherited;
  UOpenSql(qyPrj,'SELECT * FROM B2BPRJ WHERE PRJCODE > '' ''',[]);
  UOpenSql(qyTp,'SELECT * FROM B2BTP WHERE PRJCODE =:PRJCODE',[]);
end;


procedure TfmTaxIn.DBEdit1Exit(Sender: TObject);
begin
  inherited;
  FormOnUExit(Sender);
end;

procedure TfmTaxIn.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qyTp.Close;
  qyPrj.Close;
  inherited;

end;

procedure TfmTaxIn.dtpMakeChange(Sender: TObject);
begin
  inherited;
  deMakeDate.Text := FormatDateTime('yyyy/mm/dd',dtpMake.Date);

end;

procedure TfmTaxIn.DBLookupComboBox2Click(Sender: TObject);
begin
  inherited;
  with fmTax.qyTax do begin
    FieldValues['TP_REG_NO'] := qyTp.FieldValues['REG_NO'];
    FieldValues['TP_ADDRESS'] := qyTp.FieldValues['ADDRESS'];
    FieldValues['TP_UPTAE'] := qyTp.FieldValues['UPTAE'];
    FieldValues['TP_NAME'] := qyTp.FieldValues['TPNAME'];
    FieldValues['TP_BOSSNAME'] := qyTp.FieldValues['BOSS_NAME'];
  end;

end;

end.
