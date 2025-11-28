inherited fmTaxIn: TfmTaxIn
  Left = 305
  Top = 77
  Caption = '-'
  ClientHeight = 491
  ClientWidth = 534
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 534
    Height = 452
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
      Top = 50
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'2'
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 61
      Top = 80
      Width = 42
      Height = 13
      Caption = #51089#49457#51068
      FocusControl = deMakeDate
    end
    object Label5: TLabel
      Left = 47
      Top = 110
      Width = 56
      Height = 13
      Caption = #54532#47196#51229#53944
    end
    object Label6: TLabel
      Left = 33
      Top = 140
      Width = 70
      Height = 13
      Caption = #44144#47000#52376#53076#46300
    end
    object Label23: TLabel
      Left = 33
      Top = 170
      Width = 70
      Height = 13
      Caption = #44144#47000#52376#49345#54840
      FocusControl = DBEdit20
    end
    object Label24: TLabel
      Left = 75
      Top = 260
      Width = 28
      Height = 13
      Caption = #51452#49548
      FocusControl = DBEdit21
    end
    object Label25: TLabel
      Left = 75
      Top = 290
      Width = 28
      Height = 13
      Caption = #50629#53468
      FocusControl = DBEdit22
    end
    object Label26: TLabel
      Left = 75
      Top = 320
      Width = 28
      Height = 13
      Caption = #51333#47785
      FocusControl = DBEdit23
    end
    object Label27: TLabel
      Left = 75
      Top = 350
      Width = 28
      Height = 13
      Caption = #44396#48516
    end
    object Label28: TLabel
      Left = 75
      Top = 380
      Width = 28
      Height = 13
      Caption = #48708#44256
      FocusControl = DBEdit25
    end
    object Label29: TLabel
      Left = 75
      Top = 411
      Width = 28
      Height = 13
      Caption = #51452#49437
      FocusControl = DBEdit26
    end
    object Label4: TLabel
      Left = 61
      Top = 200
      Width = 42
      Height = 13
      Caption = #45824#54364#51088
      FocusControl = DBEdit3
    end
    object Label22: TLabel
      Left = 33
      Top = 230
      Width = 70
      Height = 13
      Caption = #49324#50629#51088#48264#54840
      FocusControl = DBEdit19
    end
    object DBEdit1: TDBEdit
      Left = 112
      Top = 16
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SERIALNO1'
      DataSource = fmTax.ds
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
      Top = 46
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SERIALNO2'
      DataSource = fmTax.ds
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
      Top = 76
      Width = 120
      Height = 21
      DataField = 'MAKEDATE'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 112
      Top = 106
      Width = 251
      Height = 21
      DataField = 'TP_PRJCODE'
      DataSource = fmTax.ds
      DropDownWidth = 140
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
      Top = 136
      Width = 251
      Height = 21
      DataField = 'TP_TPCODE'
      DataSource = fmTax.ds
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
    object dtpMake: TDateTimePicker
      Left = 232
      Top = 76
      Width = 21
      Height = 21
      CalAlignment = dtaLeft
      Date = 37699.517828287
      Format = 'yyyy/mm/dd'
      Time = 37699.517828287
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 3
      OnChange = dtpMakeChange
    end
    object DBEdit20: TDBEdit
      Left = 112
      Top = 166
      Width = 250
      Height = 21
      DataField = 'TP_NAME'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit21: TDBEdit
      Left = 112
      Top = 257
      Width = 384
      Height = 21
      DataField = 'TP_ADDRESS'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 9
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit22: TDBEdit
      Left = 112
      Top = 287
      Width = 384
      Height = 21
      DataField = 'TP_UPTAE'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 10
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit23: TDBEdit
      Left = 112
      Top = 317
      Width = 384
      Height = 21
      DataField = 'TP_JONGMOK'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 11
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit25: TDBEdit
      Left = 112
      Top = 377
      Width = 384
      Height = 21
      DataField = 'BIGO'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 13
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit26: TDBEdit
      Left = 112
      Top = 408
      Width = 384
      Height = 21
      DataField = 'REMARK'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 14
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 112
      Top = 339
      Width = 250
      Height = 32
      Columns = 4
      DataField = 'TAX_DIVI'
      DataSource = fmTax.ds
      Items.Strings = (
        #50689#49688
        #52397#44396' '
        #44208#51116
        #48372#47448)
      TabOrder = 12
      Values.Strings = (
        '10'
        '20'
        '30'
        '40')
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
    end
    object DBEdit3: TDBEdit
      Left = 112
      Top = 196
      Width = 250
      Height = 21
      DataField = 'TP_NAME'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 7
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit19: TDBEdit
      Left = 112
      Top = 227
      Width = 140
      Height = 21
      DataField = 'TP_REG_NO'
      DataSource = fmTax.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 8
      OnEnter = FormOnUEnter
      OnExit = DBEdit1Exit
      OnKeyDown = FormKeyDown
    end
  end
  inherited Panel2: TPanel
    Top = 452
    Width = 534
    inherited ToolBar1: TToolBar
      Left = 335
    end
  end
  inherited acList: TActionList
    Left = 320
    Top = 56
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 320
    Top = 8
  end
  object dsTp: TDataSource
    DataSet = qyTp
    Left = 440
    Top = 8
  end
  object qyTp: TQuery
    DatabaseName = 'db'
    DataSource = dsPrj
    Left = 392
    Top = 8
  end
  object qyPrj: TQuery
    DatabaseName = 'db'
    SQL.Strings = (
      'select * from b2bprj')
    Left = 392
    Top = 56
  end
  object dsPrj: TDataSource
    DataSet = qyPrj
    Left = 440
    Top = 56
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    SessionName = 'Session1_1'
    Left = 184
    Top = 16
  end
end
