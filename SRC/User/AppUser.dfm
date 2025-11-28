inherited fmUser: TfmUser
  Left = 258
  Top = 187
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    inherited pnFind: TPanel
      inherited cbFind: TComboBox
        ItemIndex = -1
        Items.Strings = (
          #51204#52404#44160#49353
          'ID'#47196' '#44160#49353
          #51060#47492#51004#47196#44160#49353)
      end
    end
  end
  inherited Panel2: TPanel
    inherited pcMain: TPageControl
      ActivePage = TS2
      TabIndex = 1
      inherited TS1: TTabSheet
        Caption = #49324#50857#51088' '#51221#48372'[&1]'
        inherited dgList: TDBGrid
          Columns = <
            item
              Expanded = False
              FieldName = 'USERID'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'USER_NAME'
              Title.Alignment = taCenter
              Width = 80
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'USER_PART'
              Title.Alignment = taCenter
              Width = 80
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'USER_TEL'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'USER_EMAIL'
              Title.Alignment = taCenter
              Visible = True
            end>
        end
      end
      object TS2: TTabSheet
        Caption = #47700#45684#48324' '#44428#54620' '#49444#51221'[&2]'
        ImageIndex = 1
        OnShow = TS2Show
        object tvMenu: TTreeView
          Left = 0
          Top = 0
          Width = 265
          Height = 366
          Align = alLeft
          HideSelection = False
          Indent = 19
          RowSelect = True
          TabOrder = 0
        end
        object DBGrid1: TDBGrid
          Left = 356
          Top = 0
          Width = 322
          Height = 366
          Align = alClient
          DataSource = dsUserMenu
          ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
          TabOrder = 1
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
              FieldName = 'ITEMCODE'
              Title.Alignment = taCenter
              Width = 66
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ITEMNAME'
              Title.Alignment = taCenter
              Visible = True
            end>
        end
        object Panel3: TPanel
          Left = 265
          Top = 0
          Width = 91
          Height = 366
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 2
          object ToolBar3: TToolBar
            Left = 16
            Top = 129
            Width = 63
            Height = 104
            Align = alNone
            AutoSize = True
            ButtonHeight = 52
            ButtonWidth = 63
            Caption = 'ToolBar1'
            EdgeBorders = []
            Flat = True
            Images = imgBtn2
            ParentShowHint = False
            ShowCaptions = True
            ShowHint = True
            TabOrder = 0
            object ToolButton7: TToolButton
              Left = 0
              Top = 0
              Action = acAdd
              Grouped = True
              Wrap = True
            end
            object ToolButton10: TToolButton
              Left = 0
              Top = 52
              Action = acSubtract
              Grouped = True
            end
          end
        end
      end
    end
  end
  inherited ds: TDataSource
    DataSet = qyUser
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
    object acAdd: TAction
      Caption = #51201#50857#54616#44592
      ImageIndex = 0
      OnExecute = acAddExecute
    end
    object acSubtract: TAction
      Caption = #51228#44144#54616#44592
      ImageIndex = 2
      OnExecute = acSubtractExecute
    end
  end
  object qyUser: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BUSER'
      'ORDER BY USERID')
    UpdateObject = updUser
    Left = 144
    Top = 160
    object qyUserUSERID: TStringField
      DisplayLabel = 'ID'
      FieldName = 'USERID'
      Origin = 'DB.B2BUSER.USERID'
      Size = 8
    end
    object qyUserPASSWD: TStringField
      DisplayLabel = #48708#48128#48264#54840
      FieldName = 'PASSWD'
      Origin = 'DB.B2BUSER.PASSWD'
      Size = 8
    end
    object qyUserUSER_PART: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'USER_PART'
      Origin = 'DB.B2BUSER.USER_PART'
      Size = 40
    end
    object qyUserUSER_NAME: TStringField
      DisplayLabel = #51060#47492
      FieldName = 'USER_NAME'
      Origin = 'DB.B2BUSER.USER_NAME'
      Size = 40
    end
    object qyUserUSER_TEL: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'USER_TEL'
      Origin = 'DB.B2BUSER.USER_TEL'
    end
    object qyUserUSER_EMAIL: TStringField
      DisplayLabel = 'EMAIL'
      FieldName = 'USER_EMAIL'
      Origin = 'DB.B2BUSER.USER_EMAIL'
      Size = 60
    end
    object qyUserONLYMAKE: TStringField
      DisplayLabel = #48372#44592#44428#54872
      FieldName = 'ONLYMAKE'
      Origin = 'DB.B2BUSER.ONLYMAKE'
      Size = 1
    end
    object qyUserAUT_10: TStringField
      FieldName = 'AUT_10'
      Origin = 'DB.B2BUSER.AUT_10'
      Size = 30
    end
    object qyUserAUT_20: TStringField
      FieldName = 'AUT_20'
      Origin = 'DB.B2BUSER.AUT_20'
      Size = 30
    end
    object qyUserAUT_30: TStringField
      FieldName = 'AUT_30'
      Origin = 'DB.B2BUSER.AUT_30'
      Size = 30
    end
    object qyUserPRJCODE: TStringField
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BUSER.PRJCODE'
      Size = 4
    end
    object qyUserPRJNAME: TStringField
      FieldName = 'PRJNAME'
      Origin = 'DB.B2BUSER.PRJNAME'
      Size = 30
    end
    object qyUserTPNAME: TStringField
      FieldName = 'TPNAME'
      Origin = 'DB.B2BUSER.TPNAME'
      Size = 60
    end
    object qyUserTPCODE: TStringField
      FieldName = 'TPCODE'
      Origin = 'DB.B2BUSER.TPCODE'
      Size = 5
    end
  end
  object updUser: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BUSER'
      'set'
      '  USERID = :USERID,'
      '  PASSWD = :PASSWD,'
      '  USER_PART = :USER_PART,'
      '  USER_NAME = :USER_NAME,'
      '  USER_TEL = :USER_TEL,'
      '  USER_EMAIL = :USER_EMAIL,'
      '  ONLYMAKE = :ONLYMAKE,'
      '  AUT_10 = :AUT_10,'
      '  AUT_20 = :AUT_20,'
      '  AUT_30 = :AUT_30,'
      '  PRJCODE = :PRJCODE,'
      '  PRJNAME = :PRJNAME,'
      '  TPNAME = :TPNAME,'
      '  TPCODE = :TPCODE'
      'where'
      '  USERID = :OLD_USERID')
    InsertSQL.Strings = (
      'insert into B2BUSER'
      '  (USERID, PASSWD, USER_PART, USER_NAME, USER_TEL, USER_EMAIL, '
      'ONLYMAKE, '
      '   AUT_10, AUT_20, AUT_30, PRJCODE, PRJNAME, TPNAME, TPCODE)'
      'values'
      
        '  (:USERID, :PASSWD, :USER_PART, :USER_NAME, :USER_TEL, :USER_EM' +
        'AIL, '
      ':ONLYMAKE, '
      
        '   :AUT_10, :AUT_20, :AUT_30, :PRJCODE, :PRJNAME, :TPNAME, :TPCO' +
        'DE)')
    DeleteSQL.Strings = (
      'delete from B2BUSER'
      'where'
      '  USERID = :OLD_USERID')
    Left = 208
    Top = 160
  end
  object qyMenu: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BUSER'
      'ORDER BY USERID')
    Left = 184
    Top = 208
  end
  object qyUserMenu: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    DataSource = ds
    SQL.Strings = (
      'SELECT * FROM B2BUSERMENU'
      'WHERE USERID=:USERID'
      'ORDER BY USERID')
    UpdateObject = updUserMenu
    Left = 144
    Top = 296
    ParamData = <
      item
        DataType = ftString
        Name = 'USERID'
        ParamType = ptUnknown
        Size = 9
      end>
    object qyUserMenuUSERID: TStringField
      DisplayLabel = 'ID'
      FieldName = 'USERID'
      Origin = 'DB.B2BUSERMENU.USERID'
      Size = 8
    end
    object qyUserMenuITEMCODE: TStringField
      DisplayLabel = #47700#45684#53076#46300
      FieldName = 'ITEMCODE'
      Origin = 'DB.B2BUSERMENU.ITEMCODE'
      Size = 12
    end
    object qyUserMenuITEMNAME: TStringField
      DisplayLabel = #47700#45684#47749
      FieldName = 'ITEMNAME'
      Origin = 'DB.B2BUSERMENU.AUTHORIZE'
      Size = 50
    end
    object qyUserMenuAUTHORIZE: TStringField
      DisplayLabel = #44428#54620
      FieldName = 'AUTHORIZE'
      Origin = 'DB.B2BUSERMENU.AUTHORIZE'
      Size = 1
    end
  end
  object dsUserMenu: TDataSource
    DataSet = qyUserMenu
    Left = 216
    Top = 296
  end
  object updUserMenu: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BUSERMENU'
      'set'
      '  USERID = :USERID,'
      '  ITEMCODE = :ITEMCODE,'
      '  ITEMNAME = :ITEMNAME,'
      '  AUTHORIZE = :AUTHORIZE'
      'where'
      '  USERID = :OLD_USERID and'
      '  ITEMCODE = :OLD_ITEMCODE')
    InsertSQL.Strings = (
      'insert into B2BUSERMENU'
      '  (USERID, ITEMCODE, ITEMNAME, AUTHORIZE)'
      'values'
      '  (:USERID, :ITEMCODE, :ITEMNAME, :AUTHORIZE)')
    DeleteSQL.Strings = (
      'delete from B2BUSERMENU'
      'where'
      '  USERID = :OLD_USERID and'
      '  ITEMCODE = :OLD_ITEMCODE')
    Left = 88
    Top = 248
  end
end
