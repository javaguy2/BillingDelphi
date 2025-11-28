inherited fmPrjList: TfmPrjList
  Left = 234
  Top = 139
  VertScrollBar.Range = 0
  BorderStyle = bsSingle
  OldCreateOrder = True
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    inherited pnFind: TPanel
      inherited cbFind: TComboBox
        ItemIndex = -1
      end
    end
  end
  inherited Panel2: TPanel
    inherited pcMain: TPageControl
      ActivePage = TS2
      TabIndex = 1
      inherited TS1: TTabSheet
        Caption = #54532#47196#51229#53944' '#47749'[&1]'
        inherited dgList: TDBGrid
          Columns = <
            item
              Expanded = False
              FieldName = 'PRJCODE'
              Title.Alignment = taCenter
              Title.Caption = #53076#46300
              Width = 50
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PRJNAME'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AMOUNT_KIND'
              Title.Alignment = taCenter
              Title.Caption = #44396#48516
              Width = 50
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DEF_AMOUNT'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AS_AMOUNT'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'APP_DATE'
              Title.Alignment = taCenter
              Width = 80
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NKEY1'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NKEY2'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'OKEY1'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'OKEY2'
              Title.Alignment = taCenter
              Visible = True
            end>
        end
      end
      object TS2: TTabSheet
        Caption = #50836#44552' '#51221#52293'[&2]'
        ImageIndex = 1
        object DBGrid1: TDBGrid
          Left = 0
          Top = 0
          Width = 678
          Height = 366
          Align = alClient
          DataSource = dsAmount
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
              FieldName = 'SERIALNO'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NQTY'
              Title.Alignment = taCenter
              Width = 120
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'APP_AMOUNT'
              Title.Alignment = taCenter
              Width = 120
              Visible = True
            end>
        end
      end
    end
  end
  object DBEdit1: TDBEdit [2]
    Left = 227
    Top = 58
    Width = 420
    Height = 16
    TabStop = False
    BorderStyle = bsNone
    DataField = 'PRJNAME'
    DataSource = ds
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    ParentColor = True
    ReadOnly = True
    TabOrder = 2
  end
  inherited ds: TDataSource
    DataSet = qyPrj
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
  end
  object upsPrj: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BPRJ'
      'set'
      '  PRJCODE = :PRJCODE,'
      '  PRJNAME = :PRJNAME,'
      '  AMOUNT_KIND = :AMOUNT_KIND,'
      '  DEF_AMOUNT = :DEF_AMOUNT,'
      '  AS_AMOUNT = :AS_AMOUNT,'
      '  NKEY1 = :NKEY1,'
      '  NKEY2 = :NKEY2,'
      '  APP_DATE = :APP_DATE,'
      '  OKEY2 = :OKEY2,'
      '  OKEY1 = :OKEY1'
      'where'
      '  PRJCODE = :OLD_PRJCODE')
    InsertSQL.Strings = (
      'insert into B2BPRJ'
      '  (PRJCODE, PRJNAME, AMOUNT_KIND, DEF_AMOUNT, AS_AMOUNT, NKEY1, '
      'NKEY2, '
      '   APP_DATE, OKEY2, OKEY1)'
      'values'
      '  (:PRJCODE, :PRJNAME, :AMOUNT_KIND, :DEF_AMOUNT, :AS_AMOUNT, '
      ':NKEY1, :NKEY2, '
      '   :APP_DATE, :OKEY2, :OKEY1)')
    DeleteSQL.Strings = (
      'delete from B2BPRJ'
      'where'
      '  PRJCODE = :OLD_PRJCODE')
    Left = 264
    Top = 120
  end
  object qyPrj: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BPRJ'
      'ORDER BY PRJCODE')
    UpdateObject = upsPrj
    Left = 184
    Top = 112
    object qyPrjPRJCODE: TStringField
      DisplayLabel = #54532#47196#51229#53944#53076#46300
      DisplayWidth = 15
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BPRJ.PRJCODE'
      Size = 4
    end
    object qyPrjPRJNAME: TStringField
      DisplayLabel = #54532#47196#51229#53944#47749
      DisplayWidth = 32
      FieldName = 'PRJNAME'
      Origin = 'DB.B2BPRJ.PRJNAME'
      Size = 30
    end
    object qyPrjAMOUNT_KIND: TStringField
      DisplayLabel = #50836#44552#51201#50857#44396#48516
      DisplayWidth = 12
      FieldName = 'AMOUNT_KIND'
      Origin = 'DB.B2BPRJ.AMOUNT_KIND'
      Size = 1
    end
    object qyPrjDEF_AMOUNT: TFloatField
      DisplayLabel = #44592#48376#50836#44552
      FieldName = 'DEF_AMOUNT'
      Origin = 'DB.B2BPRJ.DEF_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
      currency = True
    end
    object qyPrjAS_AMOUNT: TFloatField
      DisplayLabel = #50976#51648#48372#49688#47308
      FieldName = 'AS_AMOUNT'
      Origin = 'DB.B2BPRJ.AS_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
      currency = True
    end
    object qyPrjNKEY1: TFloatField
      DisplayLabel = #44228#49328#49436'1'
      FieldName = 'NKEY1'
      Origin = 'DB.B2BPRJ.NKEY1'
    end
    object qyPrjNKEY2: TFloatField
      DisplayLabel = #44228#49328#49436'2'
      FieldName = 'NKEY2'
      Origin = 'DB.B2BPRJ.NKEY2'
    end
    object qyPrjAPP_DATE: TStringField
      DisplayLabel = #51201#50857#50900
      FieldName = 'APP_DATE'
      Origin = 'DB.B2BPRJ.APP_DATE'
      EditMask = 'cccc-cc;0;'
      Size = 6
    end
    object qyPrjOKEY2: TFloatField
      DisplayLabel = #44144#47000#47749#49464#49436'2'
      FieldName = 'OKEY2'
      Origin = 'DB.B2BPRJ.OKEY2'
    end
    object qyPrjOKEY1: TFloatField
      DisplayLabel = #44144#47000#47749#49464#49436'1'
      FieldName = 'OKEY1'
      Origin = 'DB.B2BPRJ.OKEY1'
    end
  end
  object qyTmp: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BPRJ'
      'ORDER BY PRJCODE')
    Left = 352
    Top = 176
  end
  object dsAmount: TDataSource
    DataSet = qyAmount
    Left = 152
    Top = 184
  end
  object updAmount: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BPRJ_AMOUNT'
      'set'
      '  PRJCODE = :PRJCODE,'
      '  SERIALNO = :SERIALNO,'
      '  NQTY = :NQTY,'
      '  APP_AMOUNT = :APP_AMOUNT'
      'where'
      '  PRJCODE = :OLD_PRJCODE and'
      '  SERIALNO = :OLD_SERIALNO')
    InsertSQL.Strings = (
      'insert into B2BPRJ_AMOUNT'
      '  (PRJCODE, SERIALNO, NQTY, APP_AMOUNT)'
      'values'
      '  (:PRJCODE, :SERIALNO, :NQTY, :APP_AMOUNT)')
    DeleteSQL.Strings = (
      'delete from B2BPRJ_AMOUNT'
      'where'
      '  PRJCODE = :OLD_PRJCODE and'
      '  SERIALNO = :OLD_SERIALNO')
    Left = 192
    Top = 248
  end
  object qyAmount: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    DataSource = ds
    SQL.Strings = (
      'SELECT * FROM B2BPRJ_AMOUNT'
      'WHERE PRJCODE=:PRJCODE'
      'ORDER BY PRJCODE,SERIALNO')
    UpdateObject = updAmount
    Left = 208
    Top = 184
    ParamData = <
      item
        DataType = ftString
        Name = 'PRJCODE'
        ParamType = ptUnknown
        Size = 5
      end>
    object qyAmountPRJCODE: TStringField
      DisplayLabel = #54532#47196#51229#53944
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BPRJ_AMOUNT.PRJCODE'
      Size = 4
    end
    object qyAmountSERIALNO: TFloatField
      DisplayLabel = #49692#49436
      FieldName = 'SERIALNO'
      Origin = 'DB.B2BPRJ_AMOUNT.SERIALNO'
    end
    object qyAmountNQTY: TFloatField
      DisplayLabel = #44592#51456#49688#47049
      FieldName = 'NQTY'
      Origin = 'DB.B2BPRJ_AMOUNT.NQTY'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyAmountAPP_AMOUNT: TFloatField
      DisplayLabel = #51201#50857#44552#50529
      FieldName = 'APP_AMOUNT'
      Origin = 'DB.B2BPRJ_AMOUNT.APP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
  end
end
