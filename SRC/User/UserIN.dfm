inherited fmUserIn: TfmUserIn
  Left = 391
  Top = 137
  ClientHeight = 473
  ClientWidth = 560
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 560
    Height = 434
    object Label1: TLabel
      Left = 88
      Top = 34
      Width = 14
      Height = 13
      Caption = 'ID'
      FocusControl = deUser
    end
    object Label2: TLabel
      Left = 46
      Top = 74
      Width = 56
      Height = 13
      Caption = #48708#48128#48264#54840
      FocusControl = dePass
    end
    object Label3: TLabel
      Left = 74
      Top = 114
      Width = 28
      Height = 13
      Caption = #48512#49436
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 74
      Top = 154
      Width = 28
      Height = 13
      Caption = #51060#47492
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 46
      Top = 194
      Width = 56
      Height = 13
      Caption = #51204#54868#48264#54840
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 67
      Top = 234
      Width = 35
      Height = 13
      Caption = 'EMAIL'
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 46
      Top = 274
      Width = 56
      Height = 13
      Caption = #48372#44592#44428#54620
    end
    object Label8: TLabel
      Left = 282
      Top = 34
      Width = 63
      Height = 13
      Caption = #51473#48373' '#52404#53356
      FocusControl = deUser
    end
    object deUser: TDBEdit
      Left = 120
      Top = 30
      Width = 116
      Height = 21
      DataField = 'USERID'
      DataSource = fmUser.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 0
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object dePass: TDBEdit
      Left = 120
      Top = 70
      Width = 116
      Height = 21
      DataField = 'PASSWD'
      DataSource = fmUser.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      PasswordChar = '*'
      TabOrder = 1
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit3: TDBEdit
      Left = 120
      Top = 110
      Width = 272
      Height = 21
      DataField = 'USER_PART'
      DataSource = fmUser.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit4: TDBEdit
      Left = 120
      Top = 150
      Width = 272
      Height = 21
      DataField = 'USER_NAME'
      DataSource = fmUser.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 4
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit5: TDBEdit
      Left = 120
      Top = 190
      Width = 272
      Height = 21
      DataField = 'USER_TEL'
      DataSource = fmUser.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 5
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit6: TDBEdit
      Left = 120
      Top = 230
      Width = 402
      Height = 21
      DataField = 'USER_EMAIL'
      DataSource = fmUser.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object ToolBar2: TToolBar
      Left = 238
      Top = 21
      Width = 39
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      EdgeBorders = []
      Flat = True
      Images = imgBtn
      List = True
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acDual
        Wrap = True
      end
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 120
      Top = 258
      Width = 402
      Height = 38
      Columns = 2
      DataField = 'ONLYMAKE'
      DataSource = fmUser.ds
      Items.Strings = (
        #50868#50689#51088
        #49324#50857#51088)
      TabOrder = 8
      Values.Strings = (
        '0'
        '1')
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
    end
    object edPass: TEdit
      Left = 239
      Top = 70
      Width = 121
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      PasswordChar = '*'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object GroupBox1: TGroupBox
      Left = 24
      Top = 304
      Width = 497
      Height = 129
      Caption = #51088#49324#53076#46300
      TabOrder = 9
      object Label9: TLabel
        Left = 18
        Top = 32
        Width = 56
        Height = 13
        Caption = #54532#47196#51229#53944
        FocusControl = dePrjCode
      end
      object Label10: TLabel
        Left = 32
        Top = 80
        Width = 42
        Height = 13
        Caption = #44144#47000#52376
        FocusControl = deTpCode
      end
      object dePrjCode: TDBEdit
        Left = 96
        Top = 28
        Width = 65
        Height = 21
        DataField = 'PRJCODE'
        DataSource = fmUser.ds
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 0
        OnEnter = FormOnUEnter
        OnExit = FormOnUExit
        OnKeyDown = FormKeyDown
      end
      object dePrjName: TDBEdit
        Left = 208
        Top = 28
        Width = 250
        Height = 21
        DataField = 'PRJNAME'
        DataSource = fmUser.ds
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 1
        OnEnter = FormOnUEnter
        OnExit = FormOnUExit
        OnKeyDown = FormKeyDown
      end
      object ToolBar3: TToolBar
        Left = 164
        Top = 19
        Width = 39
        Height = 38
        Align = alNone
        AutoSize = True
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        EdgeBorders = []
        Flat = True
        Images = imgBtn
        List = True
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        object ToolButton4: TToolButton
          Left = 0
          Top = 0
          Action = acPrjCode
          Wrap = True
        end
      end
      object deTpCode: TDBEdit
        Left = 96
        Top = 76
        Width = 65
        Height = 21
        DataField = 'TPCODE'
        DataSource = fmUser.ds
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 3
        OnEnter = FormOnUEnter
        OnExit = FormOnUExit
        OnKeyDown = FormKeyDown
      end
      object deTpName: TDBEdit
        Left = 208
        Top = 76
        Width = 250
        Height = 21
        DataField = 'TPNAME'
        DataSource = fmUser.ds
        ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
        TabOrder = 4
        OnEnter = FormOnUEnter
        OnExit = FormOnUExit
        OnKeyDown = FormKeyDown
      end
      object ToolBar4: TToolBar
        Left = 163
        Top = 69
        Width = 39
        Height = 38
        Align = alNone
        AutoSize = True
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        EdgeBorders = []
        Flat = True
        Images = imgBtn
        List = True
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        object ToolButton5: TToolButton
          Left = 0
          Top = 0
          Action = acTpCode
          Wrap = True
        end
      end
    end
  end
  inherited Panel2: TPanel
    Top = 434
    Width = 560
    inherited ToolBar1: TToolBar
      Left = 361
    end
  end
  inherited acList: TActionList
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
    object acDual: TAction
      Caption = 'acDualCheck'
      ImageIndex = 2
      OnExecute = acDualExecute
    end
    object acPrjCode: TAction
      ImageIndex = 2
      OnExecute = acPrjCodeExecute
    end
    object acTpCode: TAction
      Caption = 'acTpCode'
      ImageIndex = 2
      OnExecute = acTpCodeExecute
    end
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    Left = 40
    Top = 48
  end
end
