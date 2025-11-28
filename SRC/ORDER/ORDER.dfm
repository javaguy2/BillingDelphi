inherited fmOrder: TfmOrder
  Left = 126
  Top = 97
  Width = 800
  Height = 506
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ggExcelConv: TGauge [0]
    Left = 0
    Top = 452
    Width = 792
    Height = 27
    Align = alBottom
    ForeColor = 14729408
    Progress = 0
    Visible = False
  end
  inherited Panel1: TPanel
    Width = 792
    inherited ToolBar1: TToolBar
      Left = 437
      Width = 354
      inherited ToolButton1: TToolButton
        DropdownMenu = popOrd
        Style = tbsDropDown
      end
      inherited ToolButton2: TToolButton
        Left = 76
      end
      inherited ToolButton3: TToolButton
        Left = 139
        DropdownMenu = popPrt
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
      Left = 366
    end
    inherited pnFind: TPanel
      Width = 365
      object qlFind: TLabel [0]
        Left = 201
        Top = 30
        Width = 7
        Height = 13
        Caption = '~'
      end
      inherited edFind: TEdit
        Left = 47
        Top = 26
        TabOrder = 3
      end
      inherited cbFind: TComboBox
        Left = 240
        Top = 2
        Width = 123
        ItemIndex = -1
        TabOrder = 2
        OnSelect = cbFindSelect
        Items.Strings = (
          #51204#52404#44160#49353
          #44144#47000#52376#49345#54840
          #51089#49457#51068#47196#44160#49353
          #51068#47144#48264#54840#44160#49353)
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
      object cbPrj: TComboBox
        Left = 100
        Top = 2
        Width = 138
        Height = 21
        DropDownCount = 10
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        ItemHeight = 13
        MaxLength = 300
        TabOrder = 1
        Text = #51204#52404#54532#47196#51229#53944#44160#49353
        OnEnter = cbPrjEnter
        Items.Strings = (
          #51204#52404#54532#47196#51229#53944#44160#49353)
      end
      object edFind2: TEdit
        Left = 217
        Top = 26
        Width = 146
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 4
      end
    end
  end
  inherited Panel2: TPanel
    Width = 792
    Height = 398
    inherited pcMain: TPageControl
      Width = 790
      Height = 396
      TabWidth = 150
      inherited TS1: TTabSheet
        Caption = #44144#47000#47749#49464#54364'[&1]'
        inherited dgList: TDBGrid
          Width = 782
          Height = 365
          Columns = <
            item
              Expanded = False
              FieldName = 'SERIALNO2'
              Title.Alignment = taCenter
              Title.Caption = #51068#47144#48264#54840
              Width = 58
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'MAKEDATE'
              Title.Alignment = taCenter
              Width = 78
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ORDERDATE'
              Title.Alignment = taCenter
              Width = 76
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TP_NAME'
              Title.Alignment = taCenter
              Width = 242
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
              Title.Caption = #49464#50529#54633#44228
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DLY_AMOUNT'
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
          Height = 365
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
  object DBEdit1: TDBEdit [3]
    Left = 320
    Top = 59
    Width = 394
    Height = 15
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
    DataSet = qyOrder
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
      Caption = #48320#54872#51088#47308
      ImageIndex = 2
      OnExecute = acDelConvExecute
    end
  end
  object qyOrder: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BORDER_LIST')
    UpdateObject = updOrder
    Left = 200
    Top = 112
    object qyOrderAPP_DATE: TStringField
      DisplayLabel = #51089#49457#50900
      FieldName = 'APP_DATE'
      Origin = 'DB.B2BORDER_LIST.APP_DATE'
      EditMask = 'cccc-cc;0;'
      Size = 6
    end
    object qyOrderMAKEDATE: TDateTimeField
      DisplayLabel = #51089#49457#51068
      FieldName = 'MAKEDATE'
      Origin = 'DB.B2BORDER_LIST.MAKEDATE'
      EditMask = 'cccc/cc/cc;1;'
    end
    object qyOrderORDERDATE: TDateTimeField
      DisplayLabel = #52397#44396#51068
      FieldName = 'ORDERDATE'
      Origin = 'DB.B2BORDER_LIST.MAKEDATE'
      EditMask = 'cccc/cc/cc;1;'
    end
    object qyOrderTP_PRJCODE: TStringField
      DisplayLabel = #44144#47000#52376#54532#47196#51229#53944#53076#46300
      DisplayWidth = 4
      FieldName = 'TP_PRJCODE'
      Origin = 'DB.B2BORDER_LIST.TP_PRJCODE'
      Size = 4
    end
    object qyOrderTP_TPCODE: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'TP_TPCODE'
      Origin = 'DB.B2BORDER_LIST.TP_TPCODE'
      Size = 5
    end
    object qyOrderB2B_PRJCODE: TStringField
      FieldName = 'B2B_PRJCODE'
      Origin = 'DB.B2BORDER_LIST.B2B_PRJCODE'
      Size = 10
    end
    object qyOrderB2B_TPCODE: TStringField
      FieldName = 'B2B_TPCODE'
      Origin = 'DB.B2BORDER_LIST.B2B_TPCODE'
      Size = 10
    end
    object qyOrderSUP_AMOUNT: TFloatField
      DisplayLabel = #44277#44553#44032#50529
      FieldName = 'SUP_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.SUP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyOrderVAT_AMOUNT: TFloatField
      DisplayLabel = #48512#44032#49464
      FieldName = 'VAT_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.VAT_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyOrderDLY_AMOUNT: TFloatField
      DisplayLabel = #50672#52404#44552#50529
      FieldName = 'DLY_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.DLY_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyOrderTAX_AMOUNT: TFloatField
      FieldName = 'TAX_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.TAX_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyOrderTOTAL_AMOUNT: TFloatField
      DisplayLabel = #52397#44396#44552#50529
      FieldName = 'TOTAL_AMOUNT'
      Origin = 'DB.B2BORDER_LIST.TOTAL_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyOrderDCDATE: TDateTimeField
      DisplayLabel = #49373#49457#51068
      FieldName = 'DCDATE'
      Origin = 'DB.B2BORDER_LIST.DCDATE'
      EditMask = 'cccc/cc/cc hh:mm:ss'
    end
    object qyOrderDMDATE: TDateTimeField
      DisplayLabel = #49688#51221#51068
      FieldName = 'DMDATE'
      Origin = 'DB.B2BORDER_LIST.DMDATE'
      EditMask = 'cccc/cc/cc hh:mm:ss'
    end
    object qyOrderUSERID: TStringField
      DisplayLabel = #49324#50857#51088
      FieldName = 'USERID'
      Origin = 'DB.B2BORDER_LIST.USERID'
      Size = 8
    end
    object qyOrderITEM_CNT: TFloatField
      DisplayLabel = #52509#49688#47049
      FieldName = 'ITEM_CNT'
      Origin = 'DB.B2BORDER_LIST.ITEM_CNT'
    end
    object qyOrderTP_NAME: TStringField
      DisplayLabel = #44144#47000#52376#49345#54840
      FieldName = 'TP_NAME'
      Origin = 'DB.B2BORDER_LIST.TP_NAME'
      Size = 60
    end
    object qyOrderSERIALNO1: TFloatField
      DisplayLabel = #51068#47144#48264#54840'1'
      FieldName = 'SERIALNO1'
      Origin = 'DB.B2BORDER_LIST.SERIALNO1'
    end
    object qyOrderSERIALNO2: TFloatField
      DisplayLabel = #51068#47144#48264#54840'2'
      FieldName = 'SERIALNO2'
      Origin = 'DB.B2BORDER_LIST.SERIALNO2'
    end
  end
  object updOrder: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BORDER_LIST'
      'set'
      '  APP_DATE = :APP_DATE,'
      '  SERIALNO1 = :SERIALNO1,'
      '  SERIALNO2 = :SERIALNO2,'
      '  MAKEDATE = :MAKEDATE,'
      '  ORDERDATE = :ORDERDATE,'
      '  TP_PRJCODE = :TP_PRJCODE,'
      '  TP_TPCODE = :TP_TPCODE,'
      '  B2B_PRJCODE = :B2B_PRJCODE,'
      '  B2B_TPCODE = :B2B_TPCODE,'
      '  ITEM_CNT = :ITEM_CNT,'
      '  SUP_AMOUNT = :SUP_AMOUNT,'
      '  VAT_AMOUNT = :VAT_AMOUNT,'
      '  DLY_AMOUNT = :DLY_AMOUNT,'
      '  TAX_AMOUNT = :TAX_AMOUNT,'
      '  TOTAL_AMOUNT = :TOTAL_AMOUNT,'
      '  DMDATE =sysdate,'
      '  USERID = :USERID,'
      '  TP_NAME = :TP_NAME'
      'where'
      '  APP_DATE = :OLD_APP_DATE and'
      '  SERIALNO1 = :OLD_SERIALNO1 and'
      '  SERIALNO2 = :OLD_SERIALNO2')
    InsertSQL.Strings = (
      'insert into B2BORDER_LIST'
      '  (APP_DATE, SERIALNO1, SERIALNO2, MAKEDATE, ORDERDATE, '
      'TP_PRJCODE, TP_TPCODE, '
      '   B2B_PRJCODE, B2B_TPCODE, ITEM_CNT, SUP_AMOUNT, VAT_AMOUNT, '
      'DLY_AMOUNT, '
      '   TAX_AMOUNT, TOTAL_AMOUNT, USERID, TP_NAME)'
      'values'
      '  (:APP_DATE, :SERIALNO1, :SERIALNO2, :MAKEDATE, :ORDERDATE, '
      ':TP_PRJCODE, '
      
        '   :TP_TPCODE, :B2B_PRJCODE, :B2B_TPCODE, :ITEM_CNT, :SUP_AMOUNT' +
        ', '
      ':VAT_AMOUNT, '
      '   :DLY_AMOUNT, :TAX_AMOUNT, :TOTAL_AMOUNT, :USERID, '
      ':TP_NAME)')
    DeleteSQL.Strings = (
      'delete from B2BORDER_LIST'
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
      'SELECT * FROM B2BORDER_DET'
      
        'WHERE APP_DATE=:APP_DATE AND SerialNo1 = :SerialNo1 and SerialNo' +
        '2 = :SerialNo2'
      'Order by APP_DATE,SerialNo1, SerialNo2,SerialNO')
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
    object qyDetSERIALNO1: TFloatField
      DisplayLabel = #51068#47144#48264#54840'1'
      FieldName = 'SERIALNO1'
      Origin = 'DB.B2BORDER_DET.SERIALNO1'
    end
    object qyDetSERIALNO2: TFloatField
      DisplayLabel = #48264#54840'2'
      FieldName = 'SERIALNO2'
      Origin = 'DB.B2BORDER_DET.SERIALNO2'
    end
    object qyDetSERIALNO: TFloatField
      DisplayLabel = #49692#49436
      FieldName = 'SERIALNO'
      Origin = 'DB.B2BORDER_DET.SERIALNO'
    end
    object qyDetDIVI: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'DIVI'
      Origin = 'DB.B2BORDER_DET.DIVI'
      Size = 2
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
      EditFormat = '###0'
    end
    object qyDetBASIC_AMOUNT: TFloatField
      DisplayLabel = #45800#44032
      FieldName = 'BASIC_AMOUNT'
      Origin = 'DB.B2BORDER_DET.BASIC_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyDetSUP_AMOUNT: TFloatField
      DisplayLabel = #44277#44553#44552#50529
      FieldName = 'SUP_AMOUNT'
      Origin = 'DB.B2BORDER_DET.SUP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyDetVAT_AMOUNT: TFloatField
      DisplayLabel = #48512#44032#49464
      FieldName = 'VAT_AMOUNT'
      Origin = 'DB.B2BORDER_DET.VAT_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyDetTAX_AMOUNT: TFloatField
      FieldName = 'TAX_AMOUNT'
      Origin = 'DB.B2BORDER_DET.TAX_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
  end
  object updDet: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BORDER_DET'
      'set'
      '  APP_DATE = :APP_DATE,'
      '  SERIALNO1 = :SERIALNO1,'
      '  SERIALNO2 = :SERIALNO2,'
      '  SERIALNO = :SERIALNO,'
      '  DIVI = :DIVI,'
      '  ITEMNAME = :ITEMNAME,'
      '  ITEMSIZE = :ITEMSIZE,'
      '  ITEM_CNT = :ITEM_CNT,'
      '  BASIC_AMOUNT = :BASIC_AMOUNT,'
      '  SUP_AMOUNT = :SUP_AMOUNT,'
      '  VAT_AMOUNT = :VAT_AMOUNT,'
      '  TAX_AMOUNT = :TAX_AMOUNT'
      'where'
      '  APP_DATE = :OLD_APP_DATE and'
      '  SERIALNO1 = :OLD_SERIALNO1 and'
      '  SERIALNO2 = :OLD_SERIALNO2 and'
      '  SERIALNO = :OLD_SERIALNO')
    InsertSQL.Strings = (
      'insert into B2BORDER_DET'
      
        '  (APP_DATE, SERIALNO1, SERIALNO2, SERIALNO, DIVI, ITEMNAME, ITE' +
        'MSIZE, '
      '   ITEM_CNT, BASIC_AMOUNT, SUP_AMOUNT, VAT_AMOUNT, TAX_AMOUNT)'
      'values'
      
        '  (:APP_DATE, :SERIALNO1, :SERIALNO2, :SERIALNO, :DIVI, :ITEMNAM' +
        'E, '
      ':ITEMSIZE, '
      '   :ITEM_CNT, :BASIC_AMOUNT, :SUP_AMOUNT, :VAT_AMOUNT, '
      ':TAX_AMOUNT)')
    DeleteSQL.Strings = (
      'delete from B2BORDER_DET'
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
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BORDER_LIST')
    Left = 352
    Top = 176
  end
  object popOrd: TPopupMenu
    Left = 432
    Top = 232
    object N2: TMenuItem
      Caption = #49464#44552#44228#49328#49436#48156#54665
      OnClick = N2Click
    end
  end
  object qyTp: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BORDER_LIST')
    Left = 352
    Top = 240
  end
  object popPrt: TPopupMenu
    Left = 488
    Top = 120
    object N3: TMenuItem
      Action = acPrint
      Caption = #44144#47000#47749#49464#49436#52636#47141
    end
    object Excel2: TMenuItem
      Caption = #44144#47000#47749#49464#49436'Excel'
      OnClick = Excel2Click
    end
    object C1: TMenuItem
      Caption = #51648#47196#50857#51648' '#52636#47141
      Hint = #51333#47308#54616#44592
      ImageIndex = 5
      OnClick = C1Click
    end
    object N1: TMenuItem
      Caption = #49345#49464#45236#50669#52392#48512
      OnClick = N1Click
    end
    object N4: TMenuItem
      Caption = #46972#48296#50857#51648' '#52636#47141
      OnClick = N4Click
    end
    object Excel1: TMenuItem
      Caption = 'Excel'#51204#54872
      OnClick = Excel1Click
    end
  end
  object popDel: TPopupMenu
    Left = 592
    Top = 120
    object MenuItem1: TMenuItem
      Caption = #48320#54872#51088#47308
      Hint = #52636#47141#54616#44592
      ImageIndex = 3
      OnClick = acDelConvExecute
    end
  end
  object qryExcel: TQuery
    DatabaseName = 'db'
    Left = 600
    Top = 215
    object qryExcelATP_TPCODE: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'ATP_TPCODE'
      Size = 5
    end
    object qryExcelATPNAME: TStringField
      DisplayLabel = #49345#54840
      FieldName = 'ATPNAME'
      Size = 60
    end
    object qryExcelARECV_ADDRESS: TStringField
      DisplayLabel = #51452#49548
      FieldName = 'ARECV_ADDRESS'
      Size = 100
    end
    object qryExcelARECV_ZIPCODE: TStringField
      DisplayLabel = #50864#54200#48264#54840
      FieldName = 'ARECV_ZIPCODE'
      Size = 6
    end
  end
end
