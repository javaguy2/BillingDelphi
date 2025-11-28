inherited fmDocListIn: TfmDocListIn
  Left = 681
  Top = 340
  Caption = #49324#50857#47928#49436' '#46321#47197' '#48143' '#49688#51221
  ClientHeight = 202
  ClientWidth = 443
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 443
    Height = 163
    object Label2: TLabel
      Left = 30
      Top = 76
      Width = 42
      Height = 13
      Caption = #47928#49436#47749
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 30
      Top = 44
      Width = 42
      Height = 13
      Caption = #48516#47448#47749
      FocusControl = DBEdit3
    end
    object DBEdit2: TDBEdit
      Left = 80
      Top = 72
      Width = 300
      Height = 21
      DataField = 'SDOCNAME'
      DataSource = fmDocList.dsList
      ImeName = 'Microsoft IME 2003'
      TabOrder = 0
    end
    object DBEdit3: TDBEdit
      Left = 80
      Top = 40
      Width = 150
      Height = 21
      Color = 8421440
      DataField = 'SDESC'
      DataSource = fmDocList.ds
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = 'Microsoft IME 2003'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
  end
  inherited Panel2: TPanel
    Top = 163
    Width = 443
    inherited ToolBar1: TToolBar
      Left = 244
    end
  end
  inherited acList: TActionList
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
end
