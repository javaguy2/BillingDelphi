inherited fmTpList: TfmTpList
  Left = 267
  Top = 202
  Width = 1024
  Height = 768
  OldCreateOrder = True
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 1016
    inherited ToolBar1: TToolBar
      Left = 700
    end
    inherited ToolBar2: TToolBar
      Left = 413
    end
    inherited pnFind: TPanel
      Width = 412
      inherited edFind: TEdit
        Left = 262
        TabOrder = 2
      end
      inherited cbFind: TComboBox
        Left = 162
        ItemIndex = -1
        TabOrder = 1
        Text = #51204' '#52404' '#44160' '#49353
        Items.Strings = (
          #51204' '#52404' '#44160' '#49353
          #44144#47000#52376#53076#46300
          #44144' '#47000' '#52376' '#47749
          #51648' '#47196' '#48264' '#54840)
      end
      object cbPrj: TComboBox
        Left = 3
        Top = 16
        Width = 159
        Height = 21
        DropDownCount = 10
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        ItemHeight = 13
        TabOrder = 0
        Text = #51204' '#52404' '#44160' '#49353
        OnSelect = cbPrjSelect
        Items.Strings = (
          #51204' '#52404' '#44160' '#49353
          #54532' '#47196' '#51229' '#53944
          #44144#47000#52376#53076#46300
          #44144' '#47000' '#52376' '#47749
          #51648' '#47196' '#48264' '#54840)
      end
    end
  end
  inherited Panel2: TPanel
    Width = 1016
    Height = 687
    inherited pcMain: TPageControl
      Width = 1014
      Height = 685
      ActivePage = TS2
      TabIndex = 1
      TabStop = False
      TabWidth = 150
      inherited TS1: TTabSheet
        Caption = #44144#47000#52376#51221#48372'[&1]'
        inherited dgList: TDBGrid
          Width = 1006
          Height = 654
          Columns = <
            item
              Expanded = False
              FieldName = 'TPCODE'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TPNAME'
              Title.Alignment = taCenter
              Width = 252
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'REG_NO'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TEL_NO'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DEF_AMOUNT'
              Title.Alignment = taCenter
              Width = 84
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AS_AMOUNT'
              Title.Alignment = taCenter
              Width = 92
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SP_AMOUNT'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'GIRONO'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'FAX_NO'
              Title.Alignment = taCenter
              Width = 100
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'RECV_ADDRESS'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'UPTAE'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'JONGMOK'
              Title.Alignment = taCenter
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AMOUNT_KIND'
              Title.Alignment = taCenter
              Visible = True
            end>
        end
      end
      object TS2: TTabSheet
        Caption = #50836#44552#51221#52293'[&2]'
        ImageIndex = 1
        object DBGrid1: TDBGrid
          Left = 0
          Top = 0
          Width = 1006
          Height = 253
          Align = alClient
          DataSource = dsTpAmount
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
        object Panel4: TPanel
          Left = 0
          Top = 253
          Width = 1006
          Height = 401
          Align = alBottom
          BevelOuter = bvNone
          Caption = 'Panel4'
          TabOrder = 1
          object dgTpReg: TDBGrid
            Left = 0
            Top = 55
            Width = 505
            Height = 346
            Align = alLeft
            DataSource = dsTpReg
            ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgMultiSelect]
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnDblClick = acAddExecute
            OnKeyDown = dgListKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'PRJNAME'
                Width = 127
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TPCODE'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TPNAME'
                Width = 208
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'GIRONO'
                Width = 106
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'USER_NAME'
                Visible = True
              end>
          end
          object Panel3: TPanel
            Left = 505
            Top = 55
            Width = 91
            Height = 346
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 1
            object ToolBar3: TToolBar
              Left = 16
              Top = 128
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
          object dgUnity: TDBGrid
            Left = 596
            Top = 55
            Width = 410
            Height = 346
            Align = alClient
            DataSource = dsUnity
            ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgMultiSelect]
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -13
            TitleFont.Name = #44404#47548#52404
            TitleFont.Style = []
            OnDblClick = acSubtractExecute
            OnKeyDown = dgListKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'PRJNAME'
                Width = 162
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DST_TPCODE'
                Title.Caption = #44144#47000#52376#53076#46300
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TPNAME'
                Width = 259
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'GIRONO'
                Width = 145
                Visible = True
              end>
          end
          object TPanel
            Left = 0
            Top = 0
            Width = 1006
            Height = 55
            Align = alTop
            BevelOuter = bvLowered
            TabOrder = 3
            object cbTpReg: TComboBox
              Left = 4
              Top = 20
              Width = 100
              Height = 21
              ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
              ItemHeight = 13
              ItemIndex = 0
              TabOrder = 0
              Text = #44144' '#47000' '#52376' '#47749
              OnChange = cbTpRegChange
              Items.Strings = (
                #44144' '#47000' '#52376' '#47749
                #49324#50629#51088#48264#54840)
            end
            object edRegTp: TEdit
              Left = 104
              Top = 20
              Width = 361
              Height = 21
              ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
              TabOrder = 1
            end
            object ToolBar4: TToolBar
              Left = 481
              Top = 1
              Width = 63
              Height = 52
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
              TabOrder = 2
              object ToolButton8: TToolButton
                Left = 0
                Top = 0
                Action = acSubSearch
              end
            end
          end
        end
      end
    end
    object DBEdit1: TDBEdit
      Left = 438
      Top = 4
      Width = 395
      Height = 17
      TabStop = False
      BorderStyle = bsNone
      DataField = 'TPNAME'
      DataSource = ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentColor = True
      TabOrder = 1
    end
  end
  object DBEdit2: TDBEdit [2]
    Left = 328
    Top = 59
    Width = 41
    Height = 16
    TabStop = False
    BorderStyle = bsNone
    DataField = 'PRJCODE'
    DataSource = ds
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    ParentColor = True
    TabOrder = 2
  end
  object DBEdit3: TDBEdit [3]
    Left = 384
    Top = 59
    Width = 50
    Height = 16
    TabStop = False
    BorderStyle = bsNone
    DataField = 'TPCODE'
    DataSource = ds
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    ParentColor = True
    TabOrder = 3
  end
  inherited ds: TDataSource
    DataSet = qyTp
    OnDataChange = dsDataChange
  end
  inherited acList: TActionList
    Left = 280
    Top = 120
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
    object acSubSearch: TAction
      Caption = #50629#52404#51312#54924
      ImageIndex = 4
      OnExecute = acSubSearchExecute
    end
  end
  object qyTp: TQuery [6]
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT T.* FROM B2BTP T')
    UpdateObject = updTp
    Left = 192
    Top = 112
    object qyTpPRJCODE: TStringField
      DisplayLabel = #54532#47196#51229#53944
      DisplayWidth = 4
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP.PRJCODE'
      Size = 4
    end
    object qyTpTPCODE: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP.TPCODE'
      Size = 5
    end
    object qyTpTPNAME: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'TPNAME'
      Origin = 'DB.B2BTP.TPNAME'
      Size = 60
    end
    object qyTpREG_NO: TStringField
      DisplayLabel = #49324#50629#51088#48264#54840
      FieldName = 'REG_NO'
      Origin = 'DB.B2BTP.REG_NO'
      EditMask = 'ccc-cc-ccccc;0;'
      Size = 10
    end
    object qyTpBOSS_NAME: TStringField
      DisplayLabel = #45824#54364#51088
      DisplayWidth = 20
      FieldName = 'BOSS_NAME'
      Origin = 'DB.B2BTP.BOSS_NAME'
      Size = 40
    end
    object qyTpTEL_NO: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'TEL_NO'
      Origin = 'DB.B2BTP.TEL_NO'
    end
    object qyTpFAX_NO: TStringField
      DisplayLabel = #54057#49828#48264#54840
      FieldName = 'FAX_NO'
      Origin = 'DB.B2BTP.FAX_NO'
    end
    object qyTpADDRESS: TStringField
      DisplayLabel = #51452#49548
      DisplayWidth = 100
      FieldName = 'ADDRESS'
      Origin = 'DB.B2BTP.ADDRESS'
      Size = 100
    end
    object qyTpUSER_PART: TStringField
      DisplayLabel = #45812#45817#51088#48512#49436
      FieldName = 'USER_PART'
      Origin = 'DB.B2BTP.USER_PART'
    end
    object qyTpUSER_NAME: TStringField
      DisplayLabel = #45812#45817#51088#51060#47492
      FieldName = 'USER_NAME'
      Origin = 'DB.B2BTP.USER_NAME'
      Size = 40
    end
    object qyTpUSER_EMAIL: TStringField
      DisplayLabel = #45812#45817#51088'EMAIL'
      FieldName = 'USER_EMAIL'
      Origin = 'DB.B2BTP.USER_EMAIL'
      Size = 60
    end
    object qyTpZIPCODE: TStringField
      DisplayLabel = #50864#54200#48264#54840
      FieldName = 'ZIPCODE'
      Origin = 'DB.B2BTP.ZIPCODE'
      EditMask = 'ccc-ccc;0;'
      Size = 6
    end
    object qyTpRECV_ZIPCODE: TStringField
      DisplayLabel = #52397#44396#51648'-'#50864#54200#48264#54840
      FieldName = 'RECV_ZIPCODE'
      Origin = 'DB.B2BTP.RECV_ZIPCODE'
      EditMask = 'ccc-ccc;0;'
      Size = 6
    end
    object qyTpRECV_ADDRESS: TStringField
      DisplayLabel = #52397#44396#51648'-'#51452#49548
      DisplayWidth = 100
      FieldName = 'RECV_ADDRESS'
      Origin = 'DB.B2BTP.RECV_ADDRESS'
      Size = 100
    end
    object qyTpDEF_AMOUNT: TFloatField
      DisplayLabel = #44592#48376#50836#44552
      FieldName = 'DEF_AMOUNT'
      Origin = 'DB.B2BTP.DEF_AMOUNT'
      DisplayFormat = '#,##0;0;'
      EditFormat = '###0;0;'
    end
    object qyTpAS_AMOUNT: TFloatField
      DisplayLabel = #50976#51648#48372#49688#47308
      FieldName = 'AS_AMOUNT'
      Origin = 'DB.B2BTP.AS_AMOUNT'
      DisplayFormat = '#,##0;0;'
      EditFormat = '###0;0;'
    end
    object qyTpGIRONO: TStringField
      DisplayLabel = #44256#44061#48264#54840
      FieldName = 'GIRONO'
      Origin = 'DB.B2BTP.GIRONO'
      Size = 12
    end
    object qyTpUPTAE: TStringField
      DisplayLabel = #50629#53468
      DisplayWidth = 60
      FieldName = 'UPTAE'
      Origin = 'DB.B2BTP.UPTAE'
      Size = 60
    end
    object qyTpJONGMOK: TStringField
      DisplayLabel = #51333#47785
      DisplayWidth = 60
      FieldName = 'JONGMOK'
      Origin = 'DB.B2BTP.JONGMOK'
      Size = 60
    end
    object qyTpAMOUNT_KIND: TStringField
      DisplayLabel = #50836#44552#51201#50857#44396#48516
      FieldName = 'AMOUNT_KIND'
      Origin = 'DB.B2BTP.AMOUNT_KIND'
      Size = 1
    end
    object qyTpUSER_ID: TStringField
      FieldName = 'USER_ID'
      Size = 15
    end
    object qyTpUSER_TEL: TStringField
      FieldName = 'USER_TEL'
    end
    object qyTpSP_AMOUNT: TFloatField
      DisplayLabel = #50557#51221#50836#44552
      FieldName = 'SP_AMOUNT'
      Origin = 'DB.B2BTP.SP_AMOUNT'
      DisplayFormat = '#,##0;0;'
      EditFormat = '###0;0;'
    end
  end
  object updTp: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BTP'
      'set'
      '  PRJCODE = :PRJCODE,'
      '  TPCODE = :TPCODE,'
      '  TPNAME = :TPNAME,'
      '  REG_NO = :REG_NO,'
      '  BOSS_NAME = :BOSS_NAME,'
      '  TEL_NO = :TEL_NO,'
      '  FAX_NO = :FAX_NO,'
      '  ADDRESS = :ADDRESS,'
      '  USER_PART = :USER_PART,'
      '  USER_NAME = :USER_NAME,'
      '  USER_TEL = :USER_TEL,'
      '  USER_ID = :USER_ID,'
      '  USER_EMAIL = :USER_EMAIL,'
      '  ZIPCODE = :ZIPCODE,'
      '  RECV_ZIPCODE = :RECV_ZIPCODE,'
      '  RECV_ADDRESS = :RECV_ADDRESS,'
      '  DEF_AMOUNT = :DEF_AMOUNT,'
      '  AS_AMOUNT = :AS_AMOUNT,'
      '  GIRONO = :GIRONO,'
      '  UPTAE = :UPTAE,'
      '  JONGMOK = :JONGMOK,'
      '  AMOUNT_KIND = :AMOUNT_KIND,'
      '  SP_AMOUNT = :SP_AMOUNT'
      'where'
      '  PRJCODE = :OLD_PRJCODE and'
      '  TPCODE = :OLD_TPCODE')
    InsertSQL.Strings = (
      'insert into B2BTP'
      '  (PRJCODE, TPCODE, TPNAME, REG_NO, BOSS_NAME, TEL_NO, FAX_NO, '
      'ADDRESS, '
      
        '   USER_PART, USER_NAME, USER_TEL, USER_ID, USER_EMAIL, ZIPCODE,' +
        ' '
      'RECV_ZIPCODE, '
      '   RECV_ADDRESS, DEF_AMOUNT, AS_AMOUNT, GIRONO, UPTAE, JONGMOK, '
      'AMOUNT_KIND, '
      '   SP_AMOUNT)'
      'values'
      
        '  (:PRJCODE, :TPCODE, :TPNAME, :REG_NO, :BOSS_NAME, :TEL_NO, :FA' +
        'X_NO, '
      ':ADDRESS, '
      
        '   :USER_PART, :USER_NAME, :USER_TEL, :USER_ID, :USER_EMAIL, :ZI' +
        'PCODE, '
      
        '   :RECV_ZIPCODE, :RECV_ADDRESS, :DEF_AMOUNT, :AS_AMOUNT, :GIRON' +
        'O, '
      ':UPTAE, '
      '   :JONGMOK, :AMOUNT_KIND, :SP_AMOUNT)')
    DeleteSQL.Strings = (
      'delete from B2BTP'
      'where'
      '  PRJCODE = :OLD_PRJCODE and'
      '  TPCODE = :OLD_TPCODE')
    Left = 200
    Top = 200
  end
  object updTpAmount: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BTP_AMOUNT'
      'set'
      '  PRJCODE = :PRJCODE,'
      '  TPCODE = :TPCODE,'
      '  SERIALNO = :SERIALNO,'
      '  NQTY = :NQTY,'
      '  APP_AMOUNT = :APP_AMOUNT'
      'where'
      '  PRJCODE = :OLD_PRJCODE and'
      '  TPCODE = :OLD_TPCODE and'
      '  SERIALNO = :OLD_SERIALNO')
    InsertSQL.Strings = (
      'insert into B2BTP_AMOUNT'
      '  (PRJCODE, TPCODE, SERIALNO, NQTY, APP_AMOUNT)'
      'values'
      '  (:PRJCODE, :TPCODE, :SERIALNO, :NQTY, :APP_AMOUNT)')
    DeleteSQL.Strings = (
      'delete from B2BTP_AMOUNT'
      'where'
      '  PRJCODE = :OLD_PRJCODE and'
      '  TPCODE = :OLD_TPCODE and'
      '  SERIALNO = :OLD_SERIALNO')
    Left = 368
    Top = 256
  end
  object qyTpAmount: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    DataSource = ds
    SQL.Strings = (
      'SELECT * FROM B2BTP_AMOUNT'
      'WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE'
      'ORDER BY SERIALNO')
    UpdateObject = updTpAmount
    Left = 312
    Top = 192
    ParamData = <
      item
        DataType = ftString
        Name = 'PRJCODE'
        ParamType = ptUnknown
        Size = 5
      end
      item
        DataType = ftString
        Name = 'TPCODE'
        ParamType = ptUnknown
        Size = 6
      end>
    object qyTpAmountPRJCODE: TStringField
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP_AMOUNT.PRJCODE'
      Size = 4
    end
    object qyTpAmountTPCODE: TStringField
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP_AMOUNT.TPCODE'
      Size = 5
    end
    object qyTpAmountSERIALNO: TFloatField
      DisplayLabel = #49692#49436
      FieldName = 'SERIALNO'
      Origin = 'DB.B2BTP_AMOUNT.SERIALNO'
    end
    object qyTpAmountNQTY: TFloatField
      DisplayLabel = #44592#51456#47049
      FieldName = 'NQTY'
      Origin = 'DB.B2BTP_AMOUNT.NQTY'
      DisplayFormat = '#,##0'
      EditFormat = '#,##0'
    end
    object qyTpAmountAPP_AMOUNT: TFloatField
      DisplayLabel = #51201#50857#44552#50529
      FieldName = 'APP_AMOUNT'
      Origin = 'DB.B2BTP_AMOUNT.APP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
  end
  object dsTpAmount: TDataSource
    DataSet = qyTpAmount
    Left = 256
    Top = 264
  end
  object qyTmp: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    Left = 464
    Top = 208
  end
  object qyUnity: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    DataSource = ds
    SQL.Strings = (
      'SELECT U.*, T.TPNAME, P.PRJNAME '
      'FROM B2BTP_UNITY U, B2BTP T, B2BPRJ P'
      'WHERE U.DST_PRJCODE = P.PRJCODE'
      'AND U.DST_PRJCODE = T.PRJCODE'
      'AND U.DST_TPCODE = T.TPCODE'
      'AND U.PRJCODE =:PRJCODE'
      'AND U.TPCODE =:TPCODE')
    UpdateObject = updUnity
    Left = 568
    Top = 208
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'PRJCODE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TPCODE'
        ParamType = ptUnknown
      end>
    object qyUnityGIRONO: TStringField
      DisplayLabel = #44256#44061#48264#54840
      FieldName = 'GIRONO'
      Origin = 'DB.B2BTP_UNITY.GIRONO'
      Size = 12
    end
    object qyUnityPRJCODE: TStringField
      DisplayLabel = #54532#47196#51229#53944#53076#46300
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP_UNITY.PRJCODE'
      Size = 4
    end
    object qyUnityTPCODE: TStringField
      DisplayLabel = #50629#52404#53076#46300
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP_UNITY.TPCODE'
      Size = 5
    end
    object qyUnityTPNAME: TStringField
      DisplayLabel = #49345#54840
      FieldName = 'TPNAME'
      Origin = 'DB.B2BTP.TPNAME'
      Size = 60
    end
    object qyUnityPRJNAME: TStringField
      DisplayLabel = #54532#47196#51229#53944#47749
      FieldName = 'PRJNAME'
      Origin = 'DB.B2BPRJ.PRJNAME'
      Size = 30
    end
    object qyUnityDST_PRJCODE: TStringField
      DisplayLabel = #45824#49345#54532#47196#51229#53944#53076#46300
      FieldName = 'DST_PRJCODE'
      Origin = 'DB.B2BTP_UNITY.DST_PRJCODE'
      Size = 4
    end
    object qyUnityDST_TPCODE: TStringField
      DisplayLabel = #45824#49345#44144#47000#52376#53076#46300
      FieldName = 'DST_TPCODE'
      Origin = 'DB.B2BTP_UNITY.DST_TPCODE'
      Size = 5
    end
  end
  object updUnity: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BTP_UNITY'
      'set'
      '  PRJCODE = :PRJCODE,'
      '  TPCODE = :TPCODE,'
      '  GIRONO = :GIRONO,'
      '  DST_PRJCODE = :DST_PRJCODE,'
      '  DST_TPCODE = :DST_TPCODE'
      'where'
      '  GIRONO = :OLD_GIRONO')
    InsertSQL.Strings = (
      'insert into B2BTP_UNITY'
      '  (PRJCODE, TPCODE, GIRONO, DST_PRJCODE, DST_TPCODE)'
      'values'
      '  (:PRJCODE, :TPCODE, :GIRONO, :DST_PRJCODE, :DST_TPCODE)')
    DeleteSQL.Strings = (
      'delete from B2BTP_UNITY'
      'where'
      '  GIRONO = :OLD_GIRONO')
    Left = 624
    Top = 272
  end
  object dsUnity: TDataSource
    DataSet = qyUnity
    Left = 512
    Top = 280
  end
  object qyTpReg: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT T.* , P.PRJNAME'
      'FROM B2BTP T, B2BPRJ P'
      'WHERE t.PRJCODE = P.PRJCODE '
      'order by t.prjcode, tpcode')
    Left = 136
    Top = 296
    object StringField1: TStringField
      DisplayLabel = #54532#47196#51229#53944
      DisplayWidth = 4
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP.PRJCODE'
      Size = 4
    end
    object StringField2: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP.TPCODE'
      Size = 5
    end
    object StringField15: TStringField
      DisplayLabel = #44256#44061#48264#54840
      FieldName = 'GIRONO'
      Origin = 'DB.B2BTP.GIRONO'
      Size = 12
    end
    object StringField10: TStringField
      DisplayLabel = #45812#45817#51088#51060#47492
      FieldName = 'USER_NAME'
      Origin = 'DB.B2BTP.USER_NAME'
      Size = 40
    end
    object qyTpRegPRJNAME: TStringField
      DisplayLabel = #54532#47196#51229#53944
      FieldName = 'PRJNAME'
      Origin = 'DB.B2BPRJ.PRJNAME'
      Size = 30
    end
    object qyTpRegTPNAME: TStringField
      DisplayLabel = #49345#54840
      FieldName = 'TPNAME'
      Origin = 'DB.B2BTP.TPNAME'
      Size = 60
    end
  end
  object dsTpReg: TDataSource
    DataSet = qyTpReg
    Left = 80
    Top = 296
  end
end
