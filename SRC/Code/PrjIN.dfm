inherited fmPrjIn: TfmPrjIn
  Left = 245
  Top = 169
  ClientHeight = 389
  ClientWidth = 542
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel1: TPanel
    Width = 542
    Height = 350
    object Label1: TLabel
      Left = 64
      Top = 18
      Width = 28
      Height = 13
      Caption = #53076#46300
      FocusControl = dePrjCode
    end
    object Label2: TLabel
      Left = 22
      Top = 50
      Width = 70
      Height = 13
      Caption = #54532#47196#51229#53944#47749
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 36
      Top = 82
      Width = 56
      Height = 13
      Caption = #50836#44552#51201#50857
    end
    object Label4: TLabel
      Left = 36
      Top = 114
      Width = 56
      Height = 13
      Caption = #44592#48376#50836#44552
      FocusControl = DBEdit4
    end
    object Label6: TLabel
      Left = 22
      Top = 146
      Width = 70
      Height = 13
      Caption = #50976#51648#48372#49688#47308
      FocusControl = DBEdit5
    end
    object Label5: TLabel
      Left = 29
      Top = 274
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'1'
      FocusControl = DBEdit3
    end
    object Label7: TLabel
      Left = 29
      Top = 306
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'2'
      FocusControl = DBEdit6
    end
    object Label8: TLabel
      Left = 227
      Top = 275
      Width = 294
      Height = 13
      Caption = #49464#44552#44228#49328#49436#50640#49436' '#49324#50857#54624' '#54532#47196#51229#53944' '#48264#54840'(2'#51088#47532')'
      FocusControl = DBEdit3
    end
    object Label9: TLabel
      Left = 227
      Top = 307
      Width = 266
      Height = 13
      Caption = #49464#44552#44228#49328#49436#50640#49436' '#49324#50857#54624' '#51068#47144' '#48264#54840'(4'#51088#47532')'
      FocusControl = DBEdit3
    end
    object Label10: TLabel
      Left = 205
      Top = 20
      Width = 189
      Height = 13
      Caption = #47560#51648#47561' '#49324#50857#46108' '#54532#47196#51229#53944' '#53076#46300
      FocusControl = DBEdit3
    end
    object Label11: TLabel
      Left = 50
      Top = 178
      Width = 42
      Height = 13
      Caption = #51201#50857#50900
      FocusControl = DBEdit1
    end
    object Label12: TLabel
      Left = 29
      Top = 210
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'1'
      FocusControl = DBEdit7
    end
    object Label13: TLabel
      Left = 29
      Top = 242
      Width = 63
      Height = 13
      Caption = #51068#47144#48264#54840'2'
      FocusControl = DBEdit8
    end
    object Label14: TLabel
      Left = 227
      Top = 211
      Width = 294
      Height = 13
      Caption = #44144#47000#47749#49464#49436#50640#49436' '#49324#50857#54624' '#54532#47196#51229#53944' '#48264#54840'(2'#51088#47532')'
      FocusControl = DBEdit7
    end
    object Label15: TLabel
      Left = 227
      Top = 243
      Width = 266
      Height = 13
      Caption = #44144#47000#47749#49464#49436#50640#49436' '#49324#50857#54624' '#51068#47144' '#48264#54840'(4'#51088#47532')'
      FocusControl = DBEdit7
    end
    object dePrjCode: TDBEdit
      Left = 102
      Top = 15
      Width = 50
      Height = 21
      DataField = 'PRJCODE'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 0
      OnEnter = FormOnUEnter
      OnExit = dePrjCodeExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit2: TDBEdit
      Left = 102
      Top = 47
      Width = 400
      Height = 21
      DataField = 'PRJNAME'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 1
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit4: TDBEdit
      Left = 102
      Top = 111
      Width = 120
      Height = 21
      DataField = 'DEF_AMOUNT'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit5: TDBEdit
      Left = 102
      Top = 143
      Width = 120
      Height = 21
      DataField = 'AS_AMOUNT'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 4
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 102
      Top = 69
      Width = 307
      Height = 35
      Columns = 3
      DataField = 'AMOUNT_KIND'
      DataSource = fmPrjList.ds
      Items.Strings = (
        '1. '#44148#48324
        '2. Byte'#48324
        '3. '#44592#53440)
      TabOrder = 2
      Values.Strings = (
        '1'
        '2'
        '3')
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
    end
    object DBEdit3: TDBEdit
      Left = 102
      Top = 271
      Width = 120
      Height = 21
      DataField = 'NKEY1'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 8
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit6: TDBEdit
      Left = 102
      Top = 303
      Width = 120
      Height = 21
      Color = clWhite
      DataField = 'NKEY2'
      DataSource = fmPrjList.ds
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      TabOrder = 9
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object edLastPrjCode: TEdit
      Left = 153
      Top = 15
      Width = 50
      Height = 21
      TabStop = False
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
    object DBEdit1: TDBEdit
      Left = 102
      Top = 175
      Width = 120
      Height = 21
      DataField = 'APP_DATE'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      MaxLength = 7
      TabOrder = 5
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit7: TDBEdit
      Left = 102
      Top = 207
      Width = 120
      Height = 21
      DataField = 'OKEY1'
      DataSource = fmPrjList.ds
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 6
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
    object DBEdit8: TDBEdit
      Left = 102
      Top = 239
      Width = 120
      Height = 21
      Color = clWhite
      DataField = 'OKEY2'
      DataSource = fmPrjList.ds
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ParentFont = False
      TabOrder = 7
      OnEnter = FormOnUEnter
      OnExit = FormOnUExit
      OnKeyDown = FormKeyDown
    end
  end
  inherited Panel2: TPanel
    Top = 350
    Width = 542
    inherited ToolBar1: TToolBar
      Left = 343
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
