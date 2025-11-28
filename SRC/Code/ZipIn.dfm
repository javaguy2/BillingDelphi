inherited fmZipIn: TfmZipIn
  Left = 265
  Top = 99
  Caption = #50864#54200#48264#54840
  ClientHeight = 264
  ClientWidth = 423
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 423
    Height = 225
    object Label2: TLabel
      Left = 20
      Top = 16
      Width = 56
      Height = 13
      Caption = #50864#54200#48264#54840
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 41
      Top = 47
      Width = 35
      Height = 13
      Caption = #49884'/'#46020
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 41
      Top = 78
      Width = 35
      Height = 13
      Caption = #44396'/'#44400
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 56
      Top = 108
      Width = 14
      Height = 13
      Caption = #46041
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 56
      Top = 139
      Width = 14
      Height = 13
      Caption = #47532
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 20
      Top = 170
      Width = 56
      Height = 13
      Caption = #49884#51089#48264#51648
      FocusControl = DBEdit7
    end
    object Label8: TLabel
      Left = 32
      Top = 201
      Width = 42
      Height = 13
      Caption = #45149#48264#51648
      FocusControl = DBEdit8
    end
    object DBEdit2: TDBEdit
      Left = 78
      Top = 14
      Width = 100
      Height = 21
      DataField = 'ZIPCODE'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 0
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit3: TDBEdit
      Left = 78
      Top = 45
      Width = 100
      Height = 21
      DataField = 'SIDO'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 1
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit4: TDBEdit
      Left = 78
      Top = 76
      Width = 161
      Height = 21
      DataField = 'GUGUN'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit5: TDBEdit
      Left = 78
      Top = 106
      Width = 323
      Height = 21
      DataField = 'DONG'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit6: TDBEdit
      Left = 78
      Top = 137
      Width = 323
      Height = 21
      DataField = 'RI'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 4
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit7: TDBEdit
      Left = 78
      Top = 167
      Width = 161
      Height = 21
      DataField = 'ST_BUNJI'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 5
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit8: TDBEdit
      Left = 78
      Top = 198
      Width = 161
      Height = 21
      DataField = 'ED_BUNJI'
      DataSource = fmZipList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
  end
  inherited Panel2: TPanel
    Top = 225
    Width = 423
    inherited ToolBar1: TToolBar
      Left = 238
    end
  end
  inherited acList: TActionList
    Left = 312
    Top = 56
    inherited asSave: TAction
      OnExecute = asSaveExecute
    end
    inherited acCancel: TAction
      OnExecute = acCancelExecute
    end
  end
  inherited imgBtn: TImageList
    Left = 320
    Top = 120
  end
end
