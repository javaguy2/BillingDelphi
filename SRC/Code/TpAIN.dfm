inherited fmTpAIn: TfmTpAIn
  Left = 357
  Top = 195
  ClientHeight = 189
  ClientWidth = 318
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 318
    Height = 150
    object Label3: TLabel
      Left = 71
      Top = 25
      Width = 28
      Height = 13
      Caption = #49692#49436
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 57
      Top = 65
      Width = 42
      Height = 13
      Caption = #44592#51456#47049
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 43
      Top = 105
      Width = 56
      Height = 13
      Caption = #51201#50857#44552#50529
      FocusControl = DBEdit5
    end
    object DBEdit3: TDBEdit
      Left = 111
      Top = 22
      Width = 60
      Height = 21
      DataField = 'SERIALNO'
      DataSource = fmTpList.dsTpAmount
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      TabOrder = 0
    end
    object DBEdit4: TDBEdit
      Left = 111
      Top = 62
      Width = 150
      Height = 21
      DataField = 'NQTY'
      DataSource = fmTpList.dsTpAmount
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 1
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit5: TDBEdit
      Left = 111
      Top = 102
      Width = 150
      Height = 21
      DataField = 'APP_AMOUNT'
      DataSource = fmTpList.dsTpAmount
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
  end
  inherited Panel2: TPanel
    Top = 150
    Width = 318
    inherited ToolBar1: TToolBar
      Left = 119
    end
  end
  inherited acList: TActionList
    Left = 200
    Top = 24
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 200
    Top = 72
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    Left = 32
    Top = 48
  end
end
