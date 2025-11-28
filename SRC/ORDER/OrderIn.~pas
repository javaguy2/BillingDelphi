unit OrderIn;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, input, ImgList, ActnList, ComCtrls, ToolWin, ExtCtrls, StdCtrls,
  Mask, DBCtrls, DB, DBTables;

type
  TfmOrderIn = class(TfmInput)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    deMakeDate: TDBEdit;
    Label4: TLabel;
    deOrderDate: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    dsTp: TDataSource;
    qyTp: TQuery;
    qyPrj: TQuery;
    dsPrj: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    Label11: TLabel;
    deDly_Amount: TDBEdit;
    dtpMake: TDateTimePicker;
    dtpOrder: TDateTimePicker;
    qyTmp: TQuery;
    Label7: TLabel;
    DBEdit3: TDBEdit;
    procedure asSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBEdit1Exit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dtpMakeChange(Sender: TObject);
    procedure DBLookupComboBox2Click(Sender: TObject);
    procedure dtpOrderChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmOrderIn: TfmOrderIn;

implementation
uses order, MAIN,billingUtil;
{$R *.dfm}

procedure TfmOrderIn.asSaveExecute(Sender: TObject);
var
    nTmpKey : Array [0..1]of Integer;
begin
  inherited;
  with fmOrder.qyOrder do begin
    UStartTransaction;
    try
      FieldValues['UserID'] := fmMain.sUserID;
      FieldByName('TOTAL_AMOUNT').AsFloat := FieldByName('TAX_AMOUNT').AsFloat+FieldByName('DLY_AMOUNT').AsFloat;
      //DCDATE, DMDATE는 updOrder의 insertsql,modifysql에 sysdate함수로 있슴.
      if (state = dsInsert) then begin
        //발행월이 프로젝트에 있는 거 보다 작으면 발행되어진 데이타에서 MAX값으로 추출..
        UGetOrderNKey(qyTmp,FieldValues['APP_DATE'],FieldValues['TP_PRJCODE'],nTmpKey);
        //저장.
        FieldValues['SERIALNO1'] := nTmpKey[0];
        FieldValues['SERIALNO2'] := nTmpKey[1];
      end;
      Post;
      ApplyUpdates;
      UCommit;
    except
      CancelUpdates;
      URollback;
     MessageDlg('저장 중에 오류가 발생하였습니다.',mtConfirmation,[mbOK],0);
   end;
   CommitUpdates;
  end;
  Close;

end;

procedure TfmOrderIn.acCancelExecute(Sender: TObject);
begin
  inherited;
  try
      fmOrder.qyOrder.Cancel;
  except
    fmOrder.qyOrder.CancelUpdates;
  end;
  Close;

end;

procedure TfmOrderIn.FormCreate(Sender: TObject);
begin
  inherited;
  UOpenSql(qyPrj,'SELECT * FROM B2BPRJ WHERE PRJNAME > '' '' ',[]);
  UOpenSql(qyTp,'SELECT * FROM B2BTP WHERE PRJCODE =:PRJCODE ORDER BY TPNAME',[]);
end;


procedure TfmOrderIn.DBEdit1Exit(Sender: TObject);
begin
  inherited;
  FormOnUExit(Sender);
  if (Sender = deDly_Amount) then begin
    with fmOrder.qyOrder do begin
      FieldValues['Total_Amount'] := FieldValues['Dly_Amount']
        + FieldValues['SUP_AMOUNT']+FieldValues['VAT_AMOUNT'];
    end;

  end;
end;

procedure TfmOrderIn.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qyTp.Close;
  qyPrj.Close;
  inherited;

end;

procedure TfmOrderIn.dtpMakeChange(Sender: TObject);
begin
  deMakeDate.Text := FormatDateTime('yyyy/mm/dd',dtpMake.Date);

end;

procedure TfmOrderIn.DBLookupComboBox2Click(Sender: TObject);
begin
  inherited;
  fmOrder.qyOrder.FieldValues['TP_NAME'] := qyTp.FieldValues['TPNAME']
end;

procedure TfmOrderIn.dtpOrderChange(Sender: TObject);
begin
  deOrderDate.Text := FormatDateTime('yyyy/mm/dd',dtpOrder.Date);

end;

end.
