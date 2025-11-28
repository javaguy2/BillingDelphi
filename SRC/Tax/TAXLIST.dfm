inherited fmTax: TfmTax
  Left = 354
  Top = 397
  Width = 800
  Height = 506
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 792
    inherited ToolBar1: TToolBar
      Left = 437
      Width = 354
      inherited ToolButton2: TToolButton
        DropdownMenu = popEdit
        Style = tbsDropDown
      end
      inherited ToolButton3: TToolButton
        Left = 139
        PopupMenu = popPrt
        Style = tbsDropDown
      end
      inherited ToolButton5: TToolButton
        Left = 215
        DropdownMenu = popDel
        Style = tbsDropDown
      end
      inherited ToolButton6: TToolButton
        Left = 291
      end
    end
    inherited ToolBar2: TToolBar
      Left = 367
    end
    inherited pnFind: TPanel
      Width = 366
      object qlFind: TLabel [0]
        Left = 230
        Top = 30
        Width = 7
        Height = 13
        Caption = '~'
      end
      inherited edFind: TEdit
        Left = 100
        Top = 26
        Width = 130
        TabOrder = 4
      end
      inherited cbFind: TComboBox
        Left = 239
        Top = 2
        Width = 125
        ItemIndex = -1
        TabOrder = 2
        OnSelect = cbFindSelect
        Items.Strings = (
          #51204#52404#44160#49353
          #44144#47000#52376#49345#54840
          #51089#49457#51068#47196#44160#49353
          #51068#47144#48264#54840#44160#49353
          #51648#47196#48264#54840#44160#49353)
      end
      object dtpAppDate: TDateTimePicker
        Left = 2
        Top = 2
        Width = 95
        Height = 21
        CalAlignment = dtaLeft
        Date = 37701.4534573495
        Format = 'yyyy'#45380'MM'#50900
        Time = 37701.4534573495
        DateFormat = dfShort
        DateMode = dmComboBox
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        Kind = dtkDate
        ParseInput = False
        TabOrder = 0
      end
      object edFind2: TEdit
        Left = 239
        Top = 26
        Width = 125
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 5
      end
      object cbPrj: TComboBox
        Left = 100
        Top = 2
        Width = 138
        Height = 21
        DropDownCount = 10
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        ItemHeight = 13
        TabOrder = 1
        Text = #51204#52404#54532#47196#51229#53944#44160#49353
        OnEnter = cbPrjEnter
        Items.Strings = (
          #51204#52404#54532#47196#51229#53944#44160#49353)
      end
      object cbDivi: TComboBox
        Left = 36
        Top = 26
        Width = 60
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        ItemHeight = 13
        TabOrder = 3
        Text = #51204#52404
        OnEnter = cbPrjEnter
        Items.Strings = (
          #51204#52404#54532#47196#51229#53944#44160#49353
          #50689#49688
          #52397#44396
          #44208#51116
          #48372#47448)
      end
    end
  end
  inherited Panel2: TPanel
    Width = 792
    Height = 425
    inherited pcMain: TPageControl
      Width = 790
      Height = 423
      ActivePage = TS2
      TabIndex = 1
      TabWidth = 150
      inherited TS1: TTabSheet
        Caption = #49464#44552#44228#49328#49436'[&1]'
        inherited dgList: TDBGrid
          Width = 782
          Height = 392
          Columns = <
            item
              Expanded = False
              FieldName = 'SERIALNO2'
              Title.Alignment = taCenter
              Title.Caption = #51068#47144#48264#54840
              Width = 56
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TP_PRJCODE'
              Title.Alignment = taCenter
              Title.Caption = #54532#47196#51229#53944
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TP_NAME'
              Title.Alignment = taCenter
              Width = 200
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SUP_AMOUNT'
              Title.Alignment = taCenter
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VAT_AMOUNT'
              Title.Alignment = taCenter
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TAX_AMOUNT'
              Title.Alignment = taCenter
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TOTAL_AMOUNT'
              Title.Alignment = taCenter
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'REMARK'
              Title.Alignment = taCenter
              Width = 300
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'USERID'
              Title.Alignment = taCenter
              Title.Caption = #49324#50857#51088'ID'
              Visible = True
            end>
        end
      end
      object TS2: TTabSheet
        Caption = #49345#49464#45236#50669'[&2]'
        ImageIndex = 1
        object DBGrid1: TDBGrid
          Left = 0
          Top = 0
          Width = 782
          Height = 392
          Align = alClient
          DataSource = dsDet
          ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          OnDblClick = dgListDblClick
          OnKeyDown = dgListKeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'SERIALNO2'
              Title.Alignment = taCenter
              Title.Caption = #51068#47144#48264#54840
              Width = 50
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SERIALNO'
              Title.Alignment = taCenter
              Width = 30
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ITEMNAME'
              Title.Alignment = taCenter
              Width = 200
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ITEMSIZE'
              Title.Alignment = taCenter
              Width = 50
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ITEM_CNT'
              Title.Alignment = taCenter
              Width = 80
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'BASIC_AMOUNT'
              Title.Alignment = taCenter
              Width = 80
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SUP_AMOUNT'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VAT_AMOUNT'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TAX_AMOUNT'
              Title.Alignment = taCenter
              Title.Caption = #49464#50529#54633#44228
              Width = 100
              Visible = True
            end>
        end
      end
    end
  end
  object DBEdit1: TDBEdit [2]
    Left = 320
    Top = 59
    Width = 394
    Height = 16
    TabStop = False
    BorderStyle = bsNone
    DataField = 'TP_NAME'
    DataSource = ds
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    ParentColor = True
    ReadOnly = True
    TabOrder = 2
  end
  inherited ds: TDataSource
    DataSet = qyTax
  end
  inherited acList: TActionList
    inherited acInsert: TAction
      OnExecute = acInsertExecute
    end
    inherited acModify: TAction
      OnExecute = acModifyExecute
    end
    inherited acDelete: TAction
      OnExecute = acDeleteExecute
    end
    inherited acPrint: TAction
      OnExecute = acPrintExecute
    end
    inherited acSearch: TAction
      OnExecute = acSearchExecute
    end
    object acDelConv: TAction
      Caption = #48320#54872#51088#47308#49325#51228
      ImageIndex = 2
      OnExecute = acDelConvExecute
    end
    object acTaxOld: TAction
      Caption = #49464#44552#44228#49328#49436' '#49464#47924#53952
      ImageIndex = 3
      OnExecute = acTaxOldExecute
    end
  end
  object qyTax: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BTAX_LIST')
    UpdateObject = updTax
    Left = 192
    Top = 112
    object qyTaxAPP_DATE: TStringField
      DisplayLabel = #51089#49457#50900
      FieldName = 'APP_DATE'
      Origin = 'DB.B2BORDER_LIST.APP_DATE'
      EditMask = 'cccc-cc;0;'
      Size = 6
    end
    object qyTaxMAKEDATE: TDateTimeField
      DisplayLabel = #51089#49457#51068
      FieldName = 'MAKEDATE'
      Origin = 'DB.B2BORDER_LIST.MAKEDATE'
      EditMask = 'cccc/cc/cc;1;'
    end
    object qyTaxTP_PRJCODE: TStringField
      DisplayLabel = #44144#47000#52376#54532#47196#51229#53944#53076#46300
      DisplayWidth = 4
      FieldName = 'TP_PRJCODE'
      Origin = 'DB.B2BORDER_LIST.TP_PRJCODE'
      Size = 4
    end
    object qyTaxTP_TPCODE: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'TP_TPCODE'
      Origin = 'DB.B2BORDER_LIST.TP_TPCODE'
      Size = 5
    end
    object qyTaxB2B_PRJCODE: TStringField
      DisplayLabel = #51088#49324#54532#47196#51229#53944#53076#46300
      FieldName = 'B2B_PRJCODE'
      Origin = 'DB.B2BORDER_LIST.B2B_PRJCODE'
      Size = 10
    end
    object qyTaxB2B_TPCODE: TStringField
      DisplayLabel = #51088#49324#49345#54840
      FieldName = 'B2B_TPCODE'
      Origin = 'DB.B2BORDER_LIST.B2B_TPCODE'
      Size = 10
    end
    object qyTaxSUP_AMOUNT: TFloatField
      DisplayLabel = #44277#44553#44032#50529
      FieldName = 'SUP_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.SUP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '##0'
    end
    object qyTaxVAT_AMOUNT: TFloatField
      DisplayLabel = #48512#44032#49464
      FieldName = 'VAT_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.VAT_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '##0'
    end
    object qyTaxTAX_AMOUNT: TFloatField
      DisplayLabel = #49464#50529#54633#44228
      FieldName = 'TAX_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.TAX_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyTaxTOTAL_AMOUNT: TFloatField
      DisplayLabel = #52397#44396#44552#50529
      FieldName = 'TOTAL_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.TOTAL_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '##0'
    end
    object qyTaxDCDATE: TDateTimeField
      DisplayLabel = #49373#49457#51068
      FieldName = 'DCDATE'
      Origin = 'DB.B2BORDER_LIST.DCDATE'
      EditMask = 'cccc/cc/cc hh:mm:ss'
    end
    object qyTaxDMDATE: TDateTimeField
      DisplayLabel = #49688#51221#51068
      FieldName = 'DMDATE'
      Origin = 'DB.B2BORDER_LIST.DMDATE'
      EditMask = 'cccc/cc/cc hh:mm:ss'
    end
    object qyTaxUSERID: TStringField
      DisplayLabel = #49324#50857#51088
      FieldName = 'USERID'
      Origin = 'DB.B2BORDER_LIST.USERID'
      Size = 8
    end
    object qyTaxITEM_CNT: TFloatField
      DisplayLabel = #52509#49688#47049
      FieldName = 'ITEM_CNT'
      Origin = 'DB.B2BORDER_LIST.ITEM_CNT'
    end
    object qyTaxTP_REG_NO: TStringField
      DisplayLabel = #49324#50629#51088#48264#54840
      FieldName = 'TP_REG_NO'
      Origin = 'DB.B2BTAX_LIST.TP_REG_NO'
      EditMask = 'ccc-cc-ccccc;0;'
      Size = 10
    end
    object qyTaxTP_NAME: TStringField
      DisplayLabel = #44144#47000#52376#49345#54840
      DisplayWidth = 30
      FieldName = 'TP_NAME'
      Origin = 'DB.B2BTAX_LIST.TP_NAME'
      Size = 60
    end
    object qyTaxTP_ADDRESS: TStringField
      DisplayLabel = #51452#49548
      DisplayWidth = 100
      FieldName = 'TP_ADDRESS'
      Origin = 'DB.B2BTAX_LIST.TP_ADDRESS'
      Size = 100
    end
    object qyTaxTP_UPTAE: TStringField
      DisplayLabel = #50629#53468
      FieldName = 'TP_UPTAE'
      Origin = 'DB.B2BTAX_LIST.TP_UPTAE'
      Size = 60
    end
    object qyTaxTP_JONGMOK: TStringField
      DisplayLabel = #51333#47785
      FieldName = 'TP_JONGMOK'
      Origin = 'DB.B2BTAX_LIST.TP_JONGMOK'
      Size = 60
    end
    object qyTaxTAX_DIVI: TStringField
      DisplayLabel = #52397#44396#44396#48516
      FieldName = 'TAX_DIVI'
      Origin = 'DB.B2BTAX_LIST.TAX_DIVI'
      Size = 2
    end
    object qyTaxBIGO: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'BIGO'
      Origin = 'DB.B2BTAX_LIST.BIGO'
      Size = 60
    end
    object qyTaxREMARK: TStringField
      DisplayLabel = #51452#49437
      FieldName = 'REMARK'
      Origin = 'DB.B2BTAX_LIST.REMARK'
      Size = 100
    end
    object qyTaxTP_BOSSNAME: TStringField
      FieldName = 'TP_BOSSNAME'
      Origin = 'DB.B2BTAX_LIST.TP_ADDRESS'
    end
    object qyTaxSERIALNO1: TFloatField
      FieldName = 'SERIALNO1'
      Origin = 'DB.B2BTAX_LIST.SERIALNO1'
    end
    object qyTaxSERIALNO2: TFloatField
      FieldName = 'SERIALNO2'
      Origin = 'DB.B2BTAX_LIST.SERIALNO2'
    end
    object qyTaxOKEY1: TFloatField
      FieldName = 'OKEY1'
      Origin = 'DB.B2BTAX_LIST.OKEY1'
    end
    object qyTaxOKEY2: TFloatField
      FieldName = 'OKEY2'
      Origin = 'DB.B2BTAX_LIST.OKEY2'
    end
  end
  object updTax: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BTAX_LIST'
      'set'
      '  APP_DATE = :APP_DATE,'
      '  SERIALNO1 = :SERIALNO1,'
      '  SERIALNO2 = :SERIALNO2,'
      '  MAKEDATE = :MAKEDATE,'
      '  B2B_PRJCODE = :B2B_PRJCODE,'
      '  B2B_TPCODE = :B2B_TPCODE,'
      '  TP_PRJCODE = :TP_PRJCODE,'
      '  TP_TPCODE = :TP_TPCODE,'
      '  TP_REG_NO = :TP_REG_NO,'
      '  TP_NAME = :TP_NAME,'
      '  TP_BOSSNAME = :TP_BOSSNAME,'
      '  TP_ADDRESS = :TP_ADDRESS,'
      '  TP_UPTAE = :TP_UPTAE,'
      '  TP_JONGMOK = :TP_JONGMOK,'
      '  ITEM_CNT = :ITEM_CNT,'
      '  SUP_AMOUNT = :SUP_AMOUNT,'
      '  VAT_AMOUNT = :VAT_AMOUNT,'
      '  TAX_AMOUNT = :TAX_AMOUNT,'
      '  TOTAL_AMOUNT = :TOTAL_AMOUNT,'
      '  TAX_DIVI = :TAX_DIVI,'
      '  BIGO = :BIGO,'
      '  USERID = :USERID,'
      '  REMARK = :REMARK'
      'where'
      '  APP_DATE = :OLD_APP_DATE and'
      '  SERIALNO1 = :OLD_SERIALNO1 and'
      '  SERIALNO2 = :OLD_SERIALNO2')
    InsertSQL.Strings = (
      'insert into B2BTAX_LIST'
      '  (APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, B2B_PRJCODE, '
      'B2B_TPCODE, TP_PRJCODE, '
      
        '   TP_TPCODE, TP_REG_NO, TP_NAME,TP_BOSSNAME, TP_ADDRESS, TP_UPT' +
        'AE, '
      'TP_JONGMOK, ITEM_CNT, '
      '   SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT, TOTAL_AMOUNT, TAX_DIVI, '
      'BIGO,  USERID, REMARK)'
      'values'
      '  (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :B2B_PRJCODE, '
      ':B2B_TPCODE, '
      
        '   :TP_PRJCODE, :TP_TPCODE, :TP_REG_NO, :TP_NAME, :TP_BOSSNAME, ' +
        ':TP_ADDRESS, '
      ':TP_UPTAE, '
      
        '   :TP_JONGMOK, :ITEM_CNT, :SUP_AMOUNT, :VAT_AMOUNT, :TAX_AMOUNT' +
        ', '
      ':TOTAL_AMOUNT, '
      '   :TAX_DIVI, :BIGO,  :USERID, :REMARK)')
    DeleteSQL.Strings = (
      'delete from B2BTAX_LIST'
      'where'
      '  APP_DATE = :OLD_APP_DATE and'
      '  SERIALNO1 = :OLD_SERIALNO1 and'
      '  SERIALNO2 = :OLD_SERIALNO2')
    Left = 256
    Top = 112
  end
  object qyDet: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    DataSource = ds
    SQL.Strings = (
      'SELECT * FROM B2BTAX_DET'
      
        'WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo' +
        '2 = :SerialNo2'
      'Order by SerialNo1, SerialNo2')
    UpdateObject = updDet
    Left = 192
    Top = 184
    ParamData = <
      item
        DataType = ftString
        Name = 'APP_DATE'
        ParamType = ptUnknown
        Size = 7
      end
      item
        DataType = ftFloat
        Name = 'SERIALNO1'
        ParamType = ptUnknown
        Size = 8
      end
      item
        DataType = ftFloat
        Name = 'SERIALNO2'
        ParamType = ptUnknown
        Size = 8
      end>
    object qyDetAPP_DATE: TStringField
      DisplayLabel = #51089#49457#50900
      FieldName = 'APP_DATE'
      Origin = 'DB.B2BORDER_DET.APP_DATE'
      EditMask = 'cccc-cc;0;'
      Size = 6
    end
    object qyDetSERIALNO: TFloatField
      DisplayLabel = #49692#49436
      FieldName = 'SERIALNO'
      Origin = 'DB.B2BORDER_DET.SERIALNO'
    end
    object qyDetITEMNAME: TStringField
      DisplayLabel = #54408#47785
      FieldName = 'ITEMNAME'
      Origin = 'DB.B2BORDER_DET.ITEMNAME'
      Size = 60
    end
    object qyDetITEMSIZE: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'ITEMSIZE'
      Origin = 'DB.B2BORDER_DET.ITEMSIZE'
    end
    object qyDetITEM_CNT: TFloatField
      DisplayLabel = #49688#47049
      FieldName = 'ITEM_CNT'
      Origin = 'DB.B2BORDER_DET.ITEM_CNT'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object qyDetBASIC_AMOUNT: TFloatField
      DisplayLabel = #45800#44032
      FieldName = 'BASIC_AMOUNT'
      Origin = 'DB.B2BORDER_DET.BASIC_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object qyDetSUP_AMOUNT: TFloatField
      DisplayLabel = #44277#44553#44552#50529
      FieldName = 'SUP_AMOUNT'
      Origin = 'DB.B2BORDER_DET.SUP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object qyDetVAT_AMOUNT: TFloatField
      DisplayLabel = #48512#44032#49464
      FieldName = 'VAT_AMOUNT'
      Origin = 'DB.B2BORDER_DET.VAT_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object qyDetTAX_AMOUNT: TFloatField
      FieldName = 'TAX_AMOUNT'
      Origin = 'DB.B2BORDER_DET.TAX_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyDetMAKEDATE: TDateTimeField
      FieldName = 'MAKEDATE'
      Origin = 'DB.B2BTAX_DET.MAKEDATE'
      EditMask = 'cccc/cc/cc;1;'
    end
    object qyDetBIGO: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'BIGO'
      Origin = 'DB.B2BTAX_DET.BIGO'
      Size = 60
    end
    object qyDetSERIALNO1: TFloatField
      FieldName = 'SERIALNO1'
      Origin = 'DB.B2BTAX_DET.SERIALNO1'
    end
    object qyDetSERIALNO2: TFloatField
      FieldName = 'SERIALNO2'
      Origin = 'DB.B2BTAX_DET.SERIALNO2'
    end
  end
  object updDet: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BTAX_DET'
      'set'
      '  APP_DATE = :APP_DATE,'
      '  SERIALNO1 = :SERIALNO1,'
      '  SERIALNO2 = :SERIALNO2,'
      '  SERIALNO = :SERIALNO,'
      '  MAKEDATE = :MAKEDATE,'
      '  ITEMNAME = :ITEMNAME,'
      '  ITEMSIZE = :ITEMSIZE,'
      '  ITEM_CNT = :ITEM_CNT,'
      '  BASIC_AMOUNT = :BASIC_AMOUNT,'
      '  SUP_AMOUNT = :SUP_AMOUNT,'
      '  VAT_AMOUNT = :VAT_AMOUNT,'
      '  TAX_AMOUNT = :TAX_AMOUNT,'
      '  BIGO = :BIGO'
      'where'
      '  APP_DATE = :OLD_APP_DATE and'
      '  SERIALNO1 = :OLD_SERIALNO1 and'
      '  SERIALNO2 = :OLD_SERIALNO2 and'
      '  SERIALNO = :OLD_SERIALNO')
    InsertSQL.Strings = (
      'insert into B2BTAX_DET'
      
        '  (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, MAKEDATE, ITEMNAME,' +
        ' '
      'ITEMSIZE, '
      '   ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, '
      'TAX_AMOUNT, '
      '   BIGO)'
      'values'
      
        '  (:APP_DATE, :SERIALNO1, :SERIALNO2, :SERIALNO, :MAKEDATE, :ITE' +
        'MNAME, '
      
        '   :ITEMSIZE, :ITEM_CNT, :BASIC_AMOUNT, :SUP_AMOUNT, :VAT_AMOUNT' +
        ', '
      '   :TAX_AMOUNT, :BIGO)')
    DeleteSQL.Strings = (
      'delete from B2BTAX_DET'
      'where'
      '  APP_DATE = :OLD_APP_DATE and'
      '  SERIALNO1 = :OLD_SERIALNO1 and'
      '  SERIALNO2 = :OLD_SERIALNO2 and'
      '  SERIALNO = :OLD_SERIALNO')
    Left = 240
    Top = 184
  end
  object dsDet: TDataSource
    DataSet = qyDet
    Left = 136
    Top = 176
  end
  object qyTmp: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BORDER_LIST')
    Left = 352
    Top = 176
  end
  object popEdit: TPopupMenu
    Left = 472
    Top = 120
    object N1: TMenuItem
      Caption = #50689#49688'/'#52397#44396' '#49688#51221
      OnClick = N1Click
    end
  end
  object popDel: TPopupMenu
    Left = 472
    Top = 184
    object MenuItem1: TMenuItem
      Action = acDelConv
      Caption = #48320#54872#51088#47308
    end
  end
  object popPrt: TPopupMenu
    Left = 584
    Top = 176
    object MenuItem2: TMenuItem
      Action = acPrint
    end
    object N2: TMenuItem
      Action = acTaxOld
    end
  end
end
