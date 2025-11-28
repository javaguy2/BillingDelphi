inherited fmTaxDetIn: TfmTaxDetIn
  Left = 341
  Top = 279
  ClientHeight = 333
  ClientWidth = 538
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 538
    Height = 294
    object Label3: TLabel
      Left = 64
      Top = 21
      Width = 28
      Height = 13
      Caption = #49692#49436
      FocusControl = DBEdit3
    end
    object Label5: TLabel
      Left = 64
      Top = 77
      Width = 28
      Height = 13
      Caption = #54408#47785
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 64
      Top = 137
      Width = 28
      Height = 13
      Caption = #45800#50948
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 64
      Top = 107
      Width = 28
      Height = 13
      Caption = #49688#47049
      FocusControl = deItemCnt
    end
    object Label8: TLabel
      Left = 64
      Top = 167
      Width = 28
      Height = 13
      Caption = #45800#44032
      FocusControl = deBasicAmount
    end
    object Label9: TLabel
      Left = 36
      Top = 197
      Width = 56
      Height = 13
      Caption = #44277#44553#44552#50529
      FocusControl = deSupAmount
    end
    object Label10: TLabel
      Left = 50
      Top = 227
      Width = 42
      Height = 13
      Caption = #48512#44032#49464
      FocusControl = deVatAmount
    end
    object Label11: TLabel
      Left = 36
      Top = 257
      Width = 56
      Height = 13
      Caption = #44552#50529#54633#44228
      FocusControl = deTaxAmount
    end
    object Label1: TLabel
      Left = 64
      Top = 48
      Width = 28
      Height = 13
      Caption = #50900#51068
      FocusControl = deMakeDate
    end
    object DBEdit3: TDBEdit
      Left = 104
      Top = 18
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SERIALNO'
      DataSource = fmTax.dsDet
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit5: TDBEdit
      Left = 104
      Top = 74
      Width = 417
      Height = 21
      DataField = 'ITEMNAME'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit6: TDBEdit
      Left = 104
      Top = 134
      Width = 134
      Height = 21
      DataField = 'ITEMSIZE'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 5
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deItemCnt: TDBEdit
      Left = 104
      Top = 104
      Width = 134
      Height = 21
      DataField = 'ITEM_CNT'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 4
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deBasicAmount: TDBEdit
      Left = 104
      Top = 164
      Width = 134
      Height = 21
      DataField = 'BASIC_AMOUNT'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deSupAmount: TDBEdit
      Left = 104
      Top = 194
      Width = 134
      Height = 21
      DataField = 'SUP_AMOUNT'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 7
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deVatAmount: TDBEdit
      Left = 104
      Top = 224
      Width = 134
      Height = 21
      DataField = 'VAT_AMOUNT'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 8
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deTaxAmount: TDBEdit
      Left = 104
      Top = 254
      Width = 134
      Height = 21
      DataField = 'TAX_AMOUNT'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 9
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deMakeDate: TDBEdit
      Left = 104
      Top = 45
      Width = 114
      Height = 21
      DataField = 'MAKEDATE'
      DataSource = fmTax.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      MaxLength = 10
      TabOrder = 1
    end
    object dtpMake: TDateTimePicker
      Left = 219
      Top = 44
      Width = 20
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
      TabOrder = 2
      TabStop = False
      OnChange = dtpMakeChange
    end
  end
  inherited Panel2: TPanel
    Top = 294
    Width = 538
    inherited ToolBar1: TToolBar
      Left = 339
    end
  end
  inherited acList: TActionList
    Left = 200
    Top = 88
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 200
    Top = 136
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    Left = 288
    Top = 16
  end
end
