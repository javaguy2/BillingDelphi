inherited fmOrderIn: TfmOrderIn
  Left = 453
  Top = 591
  ClientHeight = 279
  ClientWidth = 394
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 394
    Height = 240
    object Label1: TLabel
      Left = 40
      Top = 20
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'1'
      FocusControl = DBEdit1
    end
    object Label2: TLabel
      Left = 40
      Top = 46
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'2'
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 61
      Top = 72
      Width = 42
      Height = 13
      Caption = #51089#49457#51068
      FocusControl = deMakeDate
    end
    object Label4: TLabel
      Left = 61
      Top = 99
      Width = 42
      Height = 13
      Caption = #52397#44396#51068
      FocusControl = deOrderDate
    end
    object Label5: TLabel
      Left = 47
      Top = 125
      Width = 56
      Height = 13
      Caption = #54532#47196#51229#53944
    end
    object Label6: TLabel
      Left = 33
      Top = 152
      Width = 70
      Height = 13
      Caption = #44144#47000#52376#53076#46300
    end
    object Label11: TLabel
      Left = 47
      Top = 205
      Width = 56
      Height = 13
      Caption = #50672#52404#44552#50529
      FocusControl = deDly_Amount
    end
    object Label7: TLabel
      Left = 33
      Top = 178
      Width = 70
      Height = 13
      Caption = #44144#47000#52376#49345#54840
      FocusControl = DBEdit3
    end
    object DBEdit1: TDBEdit
      Left = 112
      Top = 16
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SERIALNO1'
      DataSource = fmOrder.ds
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 112
      Top = 42
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SERIALNO2'
      DataSource = fmOrder.ds
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object deMakeDate: TDBEdit
      Left = 112
      Top = 68
      Width = 120
      Height = 21
      DataField = 'MAKEDATE'
      DataSource = fmOrder.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object deOrderDate: TDBEdit
      Left = 112
      Top = 95
      Width = 120
      Height = 21
      DataField = 'ORDERDATE'
      DataSource = fmOrder.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 112
      Top = 121
      Width = 247
      Height = 21
      DataField = 'TP_PRJCODE'
      DataSource = fmOrder.ds
      DropDownWidth = 300
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      KeyField = 'PRJCODE'
      ListField = 'PRJCODE;PRJNAME'
      ListFieldIndex = 1
      ListSource = dsPrj
      TabOrder = 4
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 112
      Top = 148
      Width = 247
      Height = 21
      DataField = 'TP_TPCODE'
      DataSource = fmOrder.ds
      DropDownWidth = 300
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      KeyField = 'TPCODE'
      ListField = 'TPCODE;TPNAME'
      ListSource = dsTp
      TabOrder = 5
      OnClick = DBLookupComboBox2Click
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object deDly_Amount: TDBEdit
      Tag = 6
      Left = 112
      Top = 201
      Width = 140
      Height = 21
      DataField = 'DLY_AMOUNT'
      DataSource = fmOrder.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 7
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object dtpMake: TDateTimePicker
      Left = 233
      Top = 67
      Width = 21
      Height = 23
      CalAlignment = dtaLeft
      Date = 37699.517828287
      Format = 'yyyy/mm/dd'
      Time = 37699.517828287
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 8
      OnChange = dtpMakeChange
    end
    object dtpOrder: TDateTimePicker
      Left = 233
      Top = 95
      Width = 21
      Height = 23
      CalAlignment = dtaLeft
      Date = 37699.517828287
      Format = 'yyyy/mm/dd'
      Time = 37699.517828287
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 9
      OnChange = dtpOrderChange
    end
    object DBEdit3: TDBEdit
      Tag = 6
      Left = 112
      Top = 174
      Width = 246
      Height = 21
      DataField = 'TP_NAME'
      DataSource = fmOrder.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
  end
  inherited Panel2: TPanel
    Top = 240
    Width = 394
    inherited ToolBar1: TToolBar
      Left = 195
    end
  end
  inherited acList: TActionList
    Left = 8
    Top = 280
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 8
    Top = 232
  end
  object dsTp: TDataSource
    DataSet = qyTp
    Left = 8
    Top = 72
  end
  object qyTp: TQuery
    DatabaseName = 'db'
    DataSource = dsPrj
    Left = 16
    Top = 24
  end
  object qyPrj: TQuery
    DatabaseName = 'db'
    SQL.Strings = (
      'select * from b2bprj')
    Left = 8
    Top = 120
  end
  object dsPrj: TDataSource
    DataSet = qyPrj
    Left = 64
    Top = 104
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    Left = 184
    Top = 16
  end
end
