inherited fmDocKindIn: TfmDocKindIn
  Left = 280
  Top = 178
  Caption = 'fmDocKindIn'
  ClientHeight = 204
  ClientWidth = 471
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 471
    Height = 165
    object Label1: TLabel
      Left = 32
      Top = 67
      Width = 56
      Height = 13
      Caption = #48516#47448#53076#46300
      FocusControl = DBEdit1
    end
    object Label2: TLabel
      Left = 46
      Top = 107
      Width = 42
      Height = 13
      Caption = #48516#47448#47749
      FocusControl = DBEdit2
    end
    object DBEdit1: TDBEdit
      Left = 96
      Top = 64
      Width = 100
      Height = 21
      DataField = 'SCODE'
      DataSource = fmDocList.ds
      ImeName = 'Microsoft IME 2003'
      TabOrder = 0
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit2: TDBEdit
      Left = 96
      Top = 104
      Width = 300
      Height = 21
      DataField = 'SDESC'
      DataSource = fmDocList.ds
      ImeName = 'Microsoft IME 2003'
      TabOrder = 1
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
  end
  inherited Panel2: TPanel
    Top = 165
    Width = 471
    inherited ToolBar1: TToolBar
      Left = 272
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
