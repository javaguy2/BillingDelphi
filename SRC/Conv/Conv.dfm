inherited fmConv: TfmConv
  Left = 184
  Top = 149
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited dgList: TDBGrid
    Left = 185
    Width = 503
  end
  inherited Panel1: TPanel
    inherited ToolBar2: TToolBar
      Left = 206
      Width = 76
      inherited ToolButton4: TToolButton
        DropdownMenu = PopConv
        Style = tbsDropDown
      end
    end
    inherited pnFind: TPanel
      Width = 205
      inherited edFind: TEdit
        Left = 15
        Top = 40
        Visible = False
      end
      inherited cbFind: TComboBox
        Width = 200
      end
    end
  end
  object Panel2: TPanel [2]
    Left = 0
    Top = 55
    Width = 185
    Height = 398
    Align = alLeft
    Caption = 'Panel2'
    TabOrder = 2
    object lbField: TListBox
      Left = 1
      Top = 201
      Width = 183
      Height = 196
      Align = alClient
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ItemHeight = 13
      TabOrder = 0
    end
    object lbTable: TListBox
      Left = 1
      Top = 1
      Width = 183
      Height = 200
      Align = alTop
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ItemHeight = 13
      TabOrder = 1
      OnDblClick = lbTableDblClick
    end
  end
  inherited ds: TDataSource
    DataSet = qyBil
  end
  inherited acList: TActionList
    inherited acSearch: TAction
      Caption = #48320#54872'(&S)'
      OnExecute = acSearchExecute
    end
  end
  object opB2b: TOpenDialog
    DefaultExt = 'mdb'
    Filter = '*.mdb'
    Left = 408
    Top = 8
  end
  object qyBil: TQuery
    DatabaseName = 'ODb'
    SessionName = 'Default'
    Left = 192
    Top = 72
  end
  object myDb: TDatabase
    AliasName = 'b2b'
    Connected = True
    DatabaseName = 'ODb'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 56
    Top = 160
  end
  object qyTmp: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SessionName = 'Session1_1'
    SQL.Strings = (
      'SELECT * FROM B2BPRJ'
      'ORDER BY PRJCODE')
    Left = 248
    Top = 176
  end
  object DataSource1: TDataSource
    DataSet = qyTmp
    Left = 248
    Top = 120
  end
  object qyTp: TQuery
    DatabaseName = 'db'
    SessionName = 'Session1_1'
    SQL.Strings = (
      'SELECT * FROM B2BTP'
      'WHERE PRJCODE=:PRJCODE'
      'ORDER BY GIRONO')
    Left = 248
    Top = 240
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'PRJCODE'
        ParamType = ptUnknown
      end>
  end
  object qyBilTp: TQuery
    DatabaseName = 'ODb'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT * FROM '#44144#47000#52376#46321#47197#53076#46300
      'ORDER BY '#44256#44061#48264#54840)
    Left = 224
    Top = 312
  end
  object qyOrder: TQuery
    DatabaseName = 'db'
    SessionName = 'Session1_1'
    SQL.Strings = (
      'SELECT * FROM B2BTP'
      'WHERE PRJCODE=:PRJCODE'
      'ORDER BY GIRONO')
    Left = 336
    Top = 240
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'PRJCODE'
        ParamType = ptUnknown
      end>
  end
  object PopConv: TPopupMenu
    Left = 432
    Top = 288
    object ppTP: TMenuItem
      Caption = #44144#47000#52376' '#48320#54872
      OnClick = ppTPClick
    end
    object ppAmount: TMenuItem
      Caption = #49569#49688#49888#50836#44552#48320#54872
      OnClick = ppAmountClick
    end
  end
end
