inherited fmTaxDivi: TfmTaxDivi
  Left = 327
  Top = 249
  Caption = #50689#49688'/'#52397#44396' '#49688#51221
  ClientHeight = 255
  ClientWidth = 332
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 332
    Height = 216
    object rgDivi: TRadioGroup
      Left = 32
      Top = 86
      Width = 259
      Height = 115
      Caption = #44228#49328#49436' '#44396#48516
      ItemIndex = 0
      Items.Strings = (
        #50689#49688'('#49464#44552#44228#49328#49436' '#52636#47141#49884' '#50689#49688')'
        #52397#44396'('#49464#44552#44228#49328#49436' '#52636#47141#49884' '#52397#44396')'
        #44208#51116'('#52397#44396#54620' '#44552#50529#51060' '#51077#44552#46120')'
        #48372#47448'('#54644#45817' '#44144#47000#52376#44032' '#51077#44552' '#50504#54632')')
      TabOrder = 0
    end
    object rgRange: TRadioGroup
      Left = 32
      Top = 13
      Width = 259
      Height = 69
      Caption = #51201#50857' '#48276#50948
      ItemIndex = 0
      Items.Strings = (
        #54788#51116' '#44228#49328#49436#50640' '#51201#50857#54616#44592
        #44160#49353#46108' '#44228#49328#49436' '#51068#44292' '#51201#50857#54616#44592)
      TabOrder = 1
    end
  end
  inherited Panel2: TPanel
    Top = 216
    Width = 332
    inherited ToolBar1: TToolBar
      Left = 133
    end
  end
  inherited acList: TActionList
    Left = 248
    Top = 24
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 248
    Top = 72
  end
end
