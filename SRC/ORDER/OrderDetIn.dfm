inherited fmOrdDetIn: TfmOrdDetIn
  Left = 241
  Top = 199
  ClientHeight = 361
  ClientWidth = 542
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 542
    Height = 322
    object Label3: TLabel
      Left = 64
      Top = 21
      Width = 28
      Height = 13
      Caption = #49692#49436
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 36
      Top = 60
      Width = 56
      Height = 13
      Caption = #51201#50857#44396#48516
    end
    object Label5: TLabel
      Left = 64
      Top = 106
      Width = 28
      Height = 13
      Caption = #54408#47785
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 64
      Top = 166
      Width = 28
      Height = 13
      Caption = #45800#50948
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 64
      Top = 136
      Width = 28
      Height = 13
      Caption = #49688#47049
      FocusControl = deItemCnt
    end
    object Label8: TLabel
      Left = 64
      Top = 196
      Width = 28
      Height = 13
      Caption = #45800#44032
      FocusControl = deBasicAmount
    end
    object Label9: TLabel
      Left = 36
      Top = 226
      Width = 56
      Height = 13
      Caption = #44277#44553#44552#50529
      FocusControl = deSupAmount
    end
    object Label10: TLabel
      Left = 50
      Top = 256
      Width = 42
      Height = 13
      Caption = #48512#44032#49464
      FocusControl = deVatAmount
    end
    object Label11: TLabel
      Left = 36
      Top = 286
      Width = 56
      Height = 13
      Caption = #44552#50529#54633#44228
      FocusControl = deTaxAmount
    end
    object DBEdit3: TDBEdit
      Left = 104
      Top = 18
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SERIALNO'
      DataSource = fmOrder.dsDet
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
      Top = 103
      Width = 417
      Height = 21
      DataField = 'ITEMNAME'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object DBEdit6: TDBEdit
      Left = 104
      Top = 163
      Width = 134
      Height = 21
      DataField = 'ITEMSIZE'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 4
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deItemCnt: TDBEdit
      Left = 104
      Top = 133
      Width = 134
      Height = 21
      DataField = 'ITEM_CNT'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deBasicAmount: TDBEdit
      Left = 104
      Top = 193
      Width = 134
      Height = 21
      DataField = 'BASIC_AMOUNT'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 5
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deSupAmount: TDBEdit
      Left = 104
      Top = 223
      Width = 134
      Height = 21
      DataField = 'SUP_AMOUNT'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deVatAmount: TDBEdit
      Left = 104
      Top = 253
      Width = 134
      Height = 21
      DataField = 'VAT_AMOUNT'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 7
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object deTaxAmount: TDBEdit
      Left = 104
      Top = 283
      Width = 134
      Height = 21
      DataField = 'TAX_AMOUNT'
      DataSource = fmOrder.dsDet
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 8
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
      OnKeyDown = FormKeyDown
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 104
      Top = 45
      Width = 418
      Height = 48
      Columns = 3
      DataField = 'DIVI'
      DataSource = fmOrder.dsDet
      Items.Strings = (
        '1. '#44148#48324' '#51201#50857' '
        '2. KByte'#45817' '#51201#50857' '
        '3. '#44592#53440
        '4. '#50557#51221#50836#44552
        '5. '#44592#48376#50836#44552
        '6. '#50976#51648#48372#49688#44552)
      TabOrder = 1
      Values.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6')
      OnEnter = FormOnUEnter
      OnExit = DBEdit3Exit
    end
    object DBGrid1: TDBGrid
      Left = 247
      Top = 132
      Width = 276
      Height = 172
      DataSource = dsTpA
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      TabOrder = 9
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'SERIALNO'
          Title.Alignment = taCenter
          Width = 36
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NQTY'
          Title.Alignment = taCenter
          Width = 102
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'APP_AMOUNT'
          Title.Alignment = taCenter
          Width = 110
          Visible = True
        end>
    end
  end
  inherited Panel2: TPanel
    Top = 322
    Width = 542
    inherited ToolBar1: TToolBar
      Left = 343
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
    CachedUpdates = True
    DatabaseName = 'db'
    Left = 192
    Top = 8
  end
  object qyTpA: TQuery
    DatabaseName = 'db'
    DataSource = fmOrder.ds
    SQL.Strings = (
      'SELECT * FROM B2BTP_AMOUNT'
      'WHERE PRJCODE=:TP_PRJCODE AND TPCODE=:TP_TPCODE'
      'ORDER BY SERIALNO')
    Left = 320
    Top = 8
    ParamData = <
      item
        DataType = ftString
        Name = 'TP_PRJCODE'
        ParamType = ptUnknown
        Size = 5
      end
      item
        DataType = ftString
        Name = 'TP_TPCODE'
        ParamType = ptUnknown
        Size = 6
      end>
    object qyTpAPRJCODE: TStringField
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP_AMOUNT.PRJCODE'
      Size = 4
    end
    object qyTpATPCODE: TStringField
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP_AMOUNT.TPCODE'
      Size = 5
    end
    object qyTpASERIALNO: TFloatField
      DisplayLabel = #49692#49436
      FieldName = 'SERIALNO'
      Origin = 'DB.B2BTP_AMOUNT.SERIALNO'
    end
    object qyTpANQTY: TFloatField
      DisplayLabel = #44592#51456#49688#47049
      FieldName = 'NQTY'
      Origin = 'DB.B2BTP_AMOUNT.NQTY'
      DisplayFormat = '#,##0'
    end
    object qyTpAAPP_AMOUNT: TFloatField
      DisplayLabel = #51201#50857#45800#44032
      FieldName = 'APP_AMOUNT'
      Origin = 'DB.B2BTP_AMOUNT.APP_AMOUNT'
      DisplayFormat = '#,##0'
    end
  end
  object dsTpA: TDataSource
    DataSet = qyTpA
    Left = 400
    Top = 8
  end
end
