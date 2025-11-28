inherited fmDocList: TfmDocList
  Left = 230
  Top = 347
  Width = 939
  Height = 615
  Hint = #51333#47308#54616#44592
  Caption = #45803#44592'(&C)'
  Visible = True
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited dgList: TDBGrid
    Width = 369
    Height = 533
    Align = alLeft
    Columns = <
      item
        Expanded = False
        FieldName = 'SCODE'
        Title.Alignment = taCenter
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SDESC'
        Title.Alignment = taCenter
        Width = 250
        Visible = True
      end>
  end
  inherited Panel1: TPanel
    Width = 931
    inherited ToolBar1: TToolBar
      Left = 615
    end
    inherited pnFind: TPanel
      inherited cbFind: TComboBox
        ItemIndex = -1
      end
    end
  end
  object dgDocList: TDBGrid [2]
    Left = 369
    Top = 55
    Width = 562
    Height = 533
    Align = alClient
    DataSource = dsList
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    TabOrder = 2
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
        FieldName = 'SDOCNAME'
        Title.Alignment = taCenter
        Width = 385
        Visible = True
      end>
  end
  inherited ds: TDataSource
    DataSet = qyKind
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
    inherited acSearch: TAction
      OnExecute = acSearchExecute
    end
  end
  object qyKind: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT *'
      'FROM b2bDOCKIND')
    UpdateObject = updKind
    Left = 192
    Top = 112
    object qyKindSCODE: TStringField
      DisplayLabel = #48516#47448#53076#46300
      FieldName = 'SCODE'
      Origin = 'DB.B2BDOCKIND.SCODE'
      Size = 3
    end
    object qyKindSDESC: TStringField
      DisplayLabel = #48516#47448#47749
      FieldName = 'SDESC'
      Origin = 'DB.B2BDOCKIND.SDESC'
      Size = 100
    end
  end
  object updKind: TUpdateSQL
    ModifySQL.Strings = (
      'update b2bDOCKIND'
      'set'
      '  SCODE = :SCODE,'
      '  SDESC = :SDESC'
      'where'
      '  SCODE = :OLD_SCODE')
    InsertSQL.Strings = (
      'insert into b2bDOCKIND'
      '  (SCODE, SDESC)'
      'values'
      '  (:SCODE, :SDESC)')
    DeleteSQL.Strings = (
      'delete from b2bDOCKIND'
      'where'
      '  SCODE = :OLD_SCODE')
    Left = 200
    Top = 200
  end
  object dsList: TDataSource
    DataSet = qyList
    Left = 256
    Top = 264
  end
  object qyList: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    DataSource = ds
    SQL.Strings = (
      'SELECT L.*'
      '  FROM B2BDOCLIST L'
      'WHERE L.SCODE =:SCODE'
      '  ')
    UpdateObject = updList
    Left = 312
    Top = 192
    ParamData = <
      item
        DataType = ftString
        Name = 'SCODE'
        ParamType = ptUnknown
        Size = 4
      end>
    object qyListSCODE: TStringField
      DisplayLabel = #48516#47448#53076#46300
      FieldName = 'SCODE'
      Origin = 'DB.B2BDOCLIST.SCODE'
      Size = 3
    end
    object qyListSDOCNAME: TStringField
      DisplayLabel = #47928#49436#47749
      FieldName = 'SDOCNAME'
      Origin = 'DB.B2BDOCLIST.SDOCNAME'
      Size = 100
    end
  end
  object updList: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BDOCLIST'
      'set'
      '  SCODE = :SCODE,'
      '  SDOCNAME = :SDOCNAME'
      'where'
      '  SCODE = :OLD_SCODE and'
      '  SDOCNAME = :OLD_SDOCNAME')
    InsertSQL.Strings = (
      'insert into B2BDOCLIST'
      '  (SCODE, SDOCNAME)'
      'values'
      '  (:SCODE, :SDOCNAME)')
    DeleteSQL.Strings = (
      'delete from B2BDOCLIST'
      'where'
      '  SCODE = :OLD_SCODE and'
      '  SDOCNAME = :OLD_SDOCNAME')
    Left = 368
    Top = 256
  end
end
