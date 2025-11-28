unit TpList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, List, ImgList, ActnList, DB, DBTables, StdCtrls, ComCtrls,
  ToolWin, ExtCtrls, Grids, DBGrids, List2, Mask, DBCtrls;

type
  TfmTpList = class(TfmList2)
    qyTp: TQuery;
    qyTpPRJCODE: TStringField;
    qyTpTPCODE: TStringField;
    qyTpTPNAME: TStringField;
    qyTpREG_NO: TStringField;
    qyTpBOSS_NAME: TStringField;
    qyTpTEL_NO: TStringField;
    qyTpFAX_NO: TStringField;
    qyTpADDRESS: TStringField;
    qyTpUSER_PART: TStringField;
    qyTpUSER_NAME: TStringField;
    qyTpUSER_EMAIL: TStringField;
    qyTpZIPCODE: TStringField;
    qyTpRECV_ZIPCODE: TStringField;
    qyTpRECV_ADDRESS: TStringField;
    qyTpDEF_AMOUNT: TFloatField;
    qyTpAS_AMOUNT: TFloatField;
    qyTpGIRONO: TStringField;
    qyTpUPTAE: TStringField;
    qyTpJONGMOK: TStringField;
    qyTpAMOUNT_KIND: TStringField;
    updTp: TUpdateSQL;
    TS2: TTabSheet;
    updTpAmount: TUpdateSQL;
    qyTpAmount: TQuery;
    DBGrid1: TDBGrid;
    dsTpAmount: TDataSource;
    qyTpAmountPRJCODE: TStringField;
    qyTpAmountTPCODE: TStringField;
    qyTpAmountSERIALNO: TFloatField;
    qyTpAmountNQTY: TFloatField;
    qyTpAmountAPP_AMOUNT: TFloatField;
    qyTmp: TQuery;
    qyTpUSER_ID: TStringField;
    cbPrj: TComboBox;
    DBEdit1: TDBEdit;
    qyTpUSER_TEL: TStringField;
    qyUnity: TQuery;
    updUnity: TUpdateSQL;
    dsUnity: TDataSource;
    qyUnityGIRONO: TStringField;
    qyUnityPRJCODE: TStringField;
    qyUnityTPCODE: TStringField;
    qyUnityTPNAME: TStringField;
    qyUnityPRJNAME: TStringField;
    qyTpReg: TQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField10: TStringField;
    StringField15: TStringField;
    dsTpReg: TDataSource;
    qyTpRegPRJNAME: TStringField;
    acAdd: TAction;
    acSubtract: TAction;
    qyUnityDST_PRJCODE: TStringField;
    qyUnityDST_TPCODE: TStringField;
    Panel4: TPanel;
    dgTpReg: TDBGrid;
    Panel3: TPanel;
    ToolBar3: TToolBar;
    ToolButton7: TToolButton;
    ToolButton10: TToolButton;
    dgUnity: TDBGrid;
    cbTpReg: TComboBox;
    edRegTp: TEdit;
    ToolBar4: TToolBar;
    ToolButton8: TToolButton;
    acSubSearch: TAction;
    qyTpSP_AMOUNT: TFloatField;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    qyTpRegTPNAME: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure acInsertExecute(Sender: TObject);
    procedure acModifyExecute(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure acSearchExecute(Sender: TObject);
    procedure cbPrjSelect(Sender: TObject);
    procedure dgListDblClick(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure acSubtractExecute(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure acSubSearchExecute(Sender: TObject);
    procedure dsDataChange(Sender: TObject; Field: TField);
    procedure cbTpRegChange(Sender: TObject);
  private
    { Private declarations }
    sPRJCODE : String;
  public
    { Public declarations }
    fMetaRec : TMetaRec;
  end;

var
  fmTpList: TfmTpList;

implementation

uses TpIN, TpAIN,BillingUtil, prtLabel;

{$R *.dfm}

procedure TfmTpList.FormCreate(Sender: TObject);
var sSql : String;
begin
  inherited;
  fMetaRec.stField := TStringList.Create;
  fMetaRec.stResult := TStringList.Create;
  pcMain.ActivePageIndex := 0;
  sSql := 'SELECT PRJCODE, PRJNAME FROM B2BPRJ WHERE PRJCODE >'' ''';
  UOpenSql(qyTmp, sSql, []);
  cbPrj.Clear;
  While (not qyTmp.Eof) do begin
    cbPrj.Items.Add(qyTmp.FieldValues['PRJCODE']+':'+qyTmp.FieldValues['PRJNAME']);
    qyTmp.Next;
  end;
  qyTmp.Close;
  cbPrj.ItemIndex := 0;
  sPRJCODE := cbPrj.Items[cbPrj.ItemIndex];
  sPRJCODe := Copy(sPRJCODe,1,Pos(':',sPRJCODE)-1);
  acSearch.Execute;
end;

procedure TfmTpList.acInsertExecute(Sender: TObject);
var sPrjCode :String;
begin
  Case pcMain.ActivePageIndex of
    0 : begin
        fmTpIn := TfmTpIn.Create(Application);
        qyTp.Insert;
        //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
        if (cbPrj.ItemIndex > -1) then  begin
          sPrjCode := cbPrj.Items[cbPrj.ItemIndex];
          sPrjCode := Copy(sPrjCode, 1, Pos(':',sPrjCode)-1);
        end;
        qyTp.FieldValues['PRJCODE'] := sPRJCODE;
        qyTp.FieldValues['AMOUNT_KIND'] := '3';
        fmTpIn.ShowModal;
    end;
    1 : begin
        fmTpAIn := TfmTpAIn.Create(Application);
        qyTpAmount.Insert;
        qyTpAmount.FieldValues['PRJCODE'] := qyTp.FieldValues['PRJCODE'];
        qyTpAmount.FieldValues['TPCODE'] := qyTp.FieldValues['TPCODE'];
        fmTpAIn.ShowModal;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmTpList.acModifyExecute(Sender: TObject);
begin
  Case pcMain.ActivePageIndex of
    0 : begin
        qyTp.Edit;
        fmTpIn := TfmTpIn.Create(Application);
        fmTpIn.ShowModal;
    end;
    1 : begin
        qyTpAmount.Edit;
        fmTpAIn := TfmTpAIn.Create(Application);
        fmTpAIn.ShowModal;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmTpList.acDeleteExecute(Sender: TObject);
begin
  Case pcMain.ActivePageIndex of
    0 : begin
        if (qyTp.Active) and (qyTp.RecordCount > 0) then begin
          if (MessageDlg('거래처를 삭제하면 거래처 요금 정책까지 삭제 됩니다.'+#13+'정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            try
              qyTp.Delete;
              qyTp.ApplyUpdates;
            except
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
              qyTp.CancelUpdates;
            end;
          end;
        end;
    end;
    1 : begin
        if (qyTpAmount.Active) and (qyTpAmount.RecordCount > 0) then begin
          if (MessageDlg('정말로 삭제하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrYes) then begin
            try
              qyTpAmount.Delete;
              qyTpAmount.ApplyUpdates;
            except
              MessageDlg('다른 사용자가 사용중이거나 다른 이유로 삭제하지 못했습니다',mtConfirmation,[mbOk],0);
              qyTpAmount.CancelUpdates;
            end;

          end;
        end;
    end;
  end;
  acSearchExecute(sender);
end;

procedure TfmTpList.acPrintExecute(Sender: TObject);
var bm : TBookMark;
begin
  if (qyTp.Active)and (qyTp.RecordCount > 0) then begin
    qyTp.DisableControls;
    bm := qyTp.GetBookmark;
    try
      fmPrtLabel := TfmPrtLabel.Create(Application);
      fmPrtLabel.qrLabel.DataSet := qyTp;
      fmPrtLabel.qrLabel.Preview;
    finally
      qyTp.GotoBookmark(bm);
      qyTp.FreeBookmark(bm);
      qyTp.EnableControls;
    end;
  end
end;

procedure TfmTpList.acSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'SELECT * FROM B2BTP ';
  //프로젝트 전체 검색이 아니면. 프로젝트 코드가 들어 온다.
  sPrjCode := cbPrj.Items[cbPrj.ItemIndex];
  sPrjCode := Copy(sPrjCode, 1, Pos(':',sPrjCode)-1);
  sCondi := ' WHERE PRJCODE = '''+Trim(sPrjCode)+'''';
  Case cbFind.ItemIndex of
    1 : begin
      sCondi := sCondi + ' AND TPCODE like '''+Trim(edFind.Text)+'%''';
    end;
    2 : begin
      sCondi := sCondi + ' AND TPNAME like ''%'+Trim(edFind.Text)+'%''';
    end;
    3 : begin
      sCondi := sCondi + ' AND GIRONO like '''+Trim(edFind.Text)+'%''';
    end;
  end;
  With qyTp do
  begin
    close;
    SQL.Text := sSql + sCondi + ' order by tpcode';
    Open;
  end;
  qyTpAmount.Close;
  qyTpAmount.Open;
  acSubSearch.Execute;
  qyUnity.Close;
  qyUnity.Open;
end;

procedure TfmTpList.cbPrjSelect(Sender: TObject);
begin
  inherited;
  if (cbPrj.ItemIndex > -1 ) then begin
    sPRJCODE := cbPrj.Items[cbPrj.ItemIndex];
    sPRJCODe := Copy(sPRJCODe,1,Pos(':',sPRJCODE)-1);
  end else begin
    sPRJCODE :='';
  end;
end;

procedure TfmTpList.dgListDblClick(Sender: TObject);
var i : integer;
begin
  inherited;//mdiChild일때 처리 구문이 들어 있다.
  if (FormStyle = fsNormal) then begin
    for i := 0 to (fMetaRec.stField.Count -1) do begin
      fMetaRec.stResult.add(qyTp.FieldByName(fMetaRec.stField.Strings[i]).AsString);
    end;
    ModalResult := mrOk;
  end;

end;

procedure TfmTpList.acAddExecute(Sender: TObject);
var
  i : integer;
  saveBM : TBookMark;
  sSql : String;
begin
  inherited;
	saveBM := dgTpReg.DataSource.DataSet.GetBookMark;
  try
  	with dgTpReg.DataSource.DataSet do begin
  		DisableControls;

  		if IsEmpty then Exit;
      if (dgTpReg.SelectedRows.Count > 1) then begin
        //무조건 처음으로 가면 하나일때는 값이 이동해서 틀려짐
      	first;
      end;
      for i := 0 to dgTpReg.SelectedRows.Count -1 do begin
      	if not ((FieldValues['PRJCODE'] = qyTp.FieldValues['PRJCODE'])
          and (FieldValues['TPCODE'] = qyTp.FieldValues['TPCODE'] )) then begin
//          MessageDlg('자기 자신을 등록할 수 없습니다.',mtWarning,[mbOK],0);
          if not (qyUnity.Locate('DST_PRJCODE;DST_TPCODE',
                                    VarArrayOf([FieldValues['PRJCODE'],FieldValues['TPCODE']]),
                                    [loCaseInsensitive]) ) then  begin
            try
              sSql := 'SELECT t.prjcode, t.tpcode, p.prjname   '
                   + '  FROM b2btp_unity t, b2bprj p '
                   + ' WHERE girono = :girono AND t.prjcode = p.prjcode';
              with qyTmp do begin
                close;
                sql.text := sSql;
                ParamByName('girono').Value := dgTpReg.DataSource.DataSet.FieldValues['GIRONO'];
                open;
                if (qyTmp.RecordCount > 0) then begin
                  ShowMessage(qyTmp.FieldValues['PRJNAME']+' 프로젝트에 이미 통합발행으로 등록되어 있습니다.');
                  Exit;
                end;
                close;
              end;
              qyUnity.Insert;
              qyUnity.FieldValues['PRJCODE'] := qyTp.FieldValues['PRJCODE'];
              qyUnity.FieldValues['TPCODE'] := qyTp.FieldValues['TPCODE'];

              qyUnity.FieldValues['GIRONO'] := FieldValues['GIRONO'];
              qyUnity.FieldValues['DST_PRJCODE'] := FieldValues['PRJCODE'];
              qyUnity.FieldValues['DST_TPCODE'] := FieldValues['TPCODE'];
              qyUnity.ApplyUpdates;
            except
              qyUnity.CancelUpdates;
            end;
            qyUnity.CommitUpdates;
          end; //if not (qyUnity.Locate(...
				end;
        next;
    	end; //for i := 0 to dgTpReg.SelectedRows.Count -1 do begin
    end;//with dgTpReg.DataSource.DataSet do begin
    dgTpReg.DataSource.DataSet.GotoBookMark(saveBM);
  finally
  	dgTpReg.DataSource.DataSet.FreeBookmark(saveBM);
    dgTpReg.DataSource.DataSet.EnableControls;
  end;
  qyUnity.Close;
  qyUnity.Open;

end;

procedure TfmTpList.acSubtractExecute(Sender: TObject);
var
  i : integer;
  saveBM : TBookMark;
begin
  inherited;
  if not(dgUnity.Focused) then begin
  	MessageDlg('제거하는 항목을 선택하세요',mtError,[mbOK],0);
    Exit;
  end;

	saveBM := dgUnity.DataSource.DataSet.GetBookMark;
  try
  	with dgUnity.DataSource.DataSet do begin
  		DisableControls;
  		if IsEmpty then Exit;
      for i := 0 to dgUnity.SelectedRows.Count -1 do begin
        try
          qyUnity.delete;
          qyUnity.ApplyUpdates;
        except
          qyUnity.CancelUpdates;
        end;
        qyUnity.CommitUpdates;
        next;
    	end; //for i := 0 to dgUnity.SelectedRows.Count -1 do begin
    end;//with dgUnity.DataSource.DataSet do begin
    dgUnity.DataSource.DataSet.GotoBookMark(saveBM);
  finally
  	dgUnity.DataSource.DataSet.FreeBookmark(saveBM);
    dgUnity.DataSource.DataSet.EnableControls;
  end;
  qyUnity.Close;
  qyUnity.Open;

end;

procedure TfmTpList.FormActivate(Sender: TObject);
begin
  inherited;
	cbFind.ItemIndex := 2;
  edFind.SetFocus;
end;

procedure TfmTpList.acSubSearchExecute(Sender: TObject);
Var sSql,sCondi : String;
begin
  sSql := 'SELECT t.*,p.prjname FROM B2BTP T, B2BPRJ P '
				+ ' WHERE t.PRJCODE = P.PRJCODE ';
  Case cbTpReg.ItemIndex of
    0 : begin
      sCondi := ' AND t.TPNAME like ''%'+Trim(edRegTp.Text)+'%''';
    end;
    1 : begin
      sCondi := ' AND t.REG_NO like '''+Trim(edRegTp.Text)+'%''';
    end;
  end;
  With qyTpReg do
  begin
    close;
    SQL.Text := sSql + sCondi + ' order by t.prjcode,t.tpname';
    Open;
  end;
  qyTpReg.Close;
  qyTpReg.Open;
end;

procedure TfmTpList.dsDataChange(Sender: TObject; Field: TField);
begin
  inherited;
	if (cbTpReg.ItemIndex = 0) then begin
  	edRegTp.Text := qyTp.FieldByName('TPNAME').AsString ;
  end else if (cbTpReg.ItemIndex = 1) then begin
  	edRegTp.Text := qyTp.FieldByName('REG_NO').AsString ;
  end;
  acSubSearch.Execute;
end;

procedure TfmTpList.cbTpRegChange(Sender: TObject);
begin
  inherited;
	if (cbTpReg.ItemIndex = 0) then begin
  	edRegTp.Text := qyTp.FieldValues['TPNAME'] ;
  end else if (cbTpReg.ItemIndex = 1) then begin
  	edRegTp.Text := qyTp.FieldValues['REG_NO'] ;
  end;

end;

end.
