inherited fmPrjAIN: TfmPrjAIN
  Left = 449
  Top = 203
  ClientHeight = 207
  ClientWidth = 288
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 288
    Height = 168
    object Label2: TLabel
      Left = 32
      Top = 38
      Width = 56
      Height = 13
      Caption = #51068#47144#48264#54840
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 32
      Top = 78
      Width = 56
      Height = 13
      Caption = #44592#51456#49688#47049
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 32
      Top = 118
      Width = 56
      Height = 13
      Caption = #51201#50857#44552#50529
      FocusControl = DBEdit4
    end
    object DBEdit2: TDBEdit
      Left = 104
      Top = 35
      Width = 80
      Height = 21
      TabStop = False
      DataField = 'SERIALNO'
      DataSource = fmPrjList.dsAmount
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ReadOnly = True
      TabOrder = 0
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit3: TDBEdit
      Left = 104
      Top = 75
      Width = 150
      Height = 21
      DataField = 'NQTY'
      DataSource = fmPrjList.dsAmount
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 1
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit4: TDBEdit
      Left = 104
      Top = 115
      Width = 150
      Height = 21
      DataField = 'APP_AMOUNT'
      DataSource = fmPrjList.dsAmount
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
  end
  inherited Panel2: TPanel
    Top = 168
    Width = 288
    inherited ToolBar1: TToolBar
      Left = 89
    end
  end
  inherited acList: TActionList
    Left = 192
    Top = 16
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 232
    Top = 16
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    Left = 32
    Top = 48
  end
end
