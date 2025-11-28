object fmPrtGiro: TfmPrtGiro
  Left = 51
  Top = 173
  Width = 355
  Height = 311
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  Caption = #51648#47196' '#52636#47141#54616#44592
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object qrGiro: TQuickRep
    Left = -9
    Top = 232
    Width = 1270
    Height = 898
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = qrGiroBeforePrint
    DataSet = qyOrder
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'OCR-B-1'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE')
    Functions.DATA = (
      '0'
      '0'
      #39#39)
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poLandscape
    Page.PaperSize = A3
    Page.Values = (
      150
      2970
      140
      4200
      220
      0
      0)
    PrinterSettings.Copies = 1
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.OutputBin = Auto
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 80
    object DetailBand1: TQRBand
      Left = 67
      Top = 42
      Width = 1203
      Height = 269
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = DetailBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        889.661458333334
        3978.671875)
      BandType = rbDetail
      object QRDBText6: TQRDBText
        Left = 378
        Top = 82
        Width = 178
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1248.83333333333
          272.520833333333
          587.375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'TOTAL_AMOUNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = qrdbAmountPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 365
        Top = 102
        Width = 178
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1206.5
          336.020833333333
          587.375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'TP_NAME'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object GiroNO2: TQRLabel
        Left = 365
        Top = 121
        Width = 178
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1206.5
          399.520833333333
          587.375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'GiroNO2'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 861
        Top = 46
        Width = 125
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          2846.91666666667
          150.8125
          412.75)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'TOTAL_AMOUNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = qrdbAmountPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object qrdbAmount: TQRDBText
        Left = 48
        Top = 82
        Width = 179
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          158.75
          272.520833333333
          592.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'TOTAL_AMOUNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = qrdbAmountPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 35
        Top = 102
        Width = 179
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          116.416666666667
          336.020833333333
          592.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'TP_NAME'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object GiroNO1: TQRLabel
        Left = 35
        Top = 121
        Width = 179
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          116.416666666667
          399.520833333333
          592.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'GiroNO1'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText25: TQRDBText
        Left = 634
        Top = 140
        Width = 152
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          2098.14583333333
          463.020833333333
          502.708333333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'TP_NAME'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object GiroNO3: TQRLabel
        Left = 634
        Top = 159
        Width = 152
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          2098.14583333333
          526.520833333333
          502.708333333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'GiroNO3'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText27: TQRDBText
        Left = 634
        Top = 179
        Width = 152
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          2098.14583333333
          592.666666666667
          502.708333333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'ORDERDATE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText13: TQRDBText
        Left = 222
        Top = 6
        Width = 72
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          732.895833333333
          18.5208333333333
          238.125)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = fmOrder.qyOrder
        DataField = 'SERIALNO1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'OCR-B-1'
        Font.Style = [fsBold]
        OnPrint = QRDBText13Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qlTerm: TQRLabel
        Left = 35
        Top = 140
        Width = 179
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          116.416666666667
          463.020833333333
          592.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824#49345#44592#44036
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = qlTermPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 365
        Top = 140
        Width = 178
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1206.5
          463.020833333333
          587.375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824#49345#44592#44036
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = qlTermPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 829
        Top = 140
        Width = 219
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          46.3020833333333
          2741.74479166667
          463.020833333333
          724.296875)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824#49345#44592#44036
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = qlTermPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 35
        Top = 179
        Width = 179
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          116.416666666667
          592.666666666667
          592.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45225#44592#51068
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = QRLabel3Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 365
        Top = 159
        Width = 178
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1206.5
          526.520833333333
          587.375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'ORDERDATE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 35
        Top = 159
        Width = 179
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          116.416666666667
          526.520833333333
          592.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyOrder
        DataField = 'ORDERDATE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 365
        Top = 179
        Width = 178
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1206.5
          592.666666666667
          587.375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45225#44592#51068
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = QRLabel3Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 829
        Top = 159
        Width = 220
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          46.3020833333333
          2741.74479166667
          525.859375
          727.604166666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45225#44592#51068
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        OnPrint = QRLabel3Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object REGNO: TQRLabel
        Left = 830
        Top = 179
        Width = 152
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          2743.72916666667
          592.666666666667
          502.708333333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'REGNO'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qlOcr: TQRLabel
        Left = 610
        Top = 94
        Width = 358
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          46.3020833333333
          2017.44791666667
          310.885416666667
          1184.01041666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '5432109876543210987654321098765432109876543210987654321'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'OCR-B 10 BT'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 347
    Height = 284
    TabOrder = 1
    object Label3: TLabel
      Left = 34
      Top = 36
      Width = 84
      Height = 13
      Caption = #50836#44552#45824#49345#44592#44036
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 62
      Top = 100
      Width = 56
      Height = 13
      Caption = #45225' '#44592' '#51068
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 274
      Top = 36
      Width = 28
      Height = 13
      Caption = #48512#53552
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 274
      Top = 67
      Width = 28
      Height = 13
      Caption = #44620#51648
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 62
      Top = 132
      Width = 56
      Height = 13
      Caption = #44552#50529#51208#49324
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 76
      Top = 164
      Width = 42
      Height = 13
      Caption = #51088#47551#49688
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object ToolBar2: TToolBar
      Left = 28
      Top = 204
      Width = 292
      Height = 42
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 96
      Caption = 'ToolBar2'
      EdgeBorders = [ebLeft, ebTop, ebRight, ebBottom]
      Flat = True
      Images = imgBtn2
      List = True
      ParentShowHint = False
      ShowCaptions = True
      ShowHint = True
      TabOrder = 3
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acPreview
      end
      object ToolButton3: TToolButton
        Left = 96
        Top = 0
        Action = acPrint
      end
      object ToolButton4: TToolButton
        Left = 192
        Top = 0
        Action = acClose
      end
    end
    object dtmTerm2: TDateTimePicker
      Left = 129
      Top = 64
      Width = 128
      Height = 21
      CalAlignment = dtaLeft
      Date = 37653.4534573495
      Time = 37653.4534573495
      DateFormat = dfLong
      DateMode = dmComboBox
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Kind = dtkDate
      ParseInput = False
      ParentFont = False
      TabOrder = 1
    end
    object dtmTerm1: TDateTimePicker
      Left = 129
      Top = 32
      Width = 128
      Height = 21
      CalAlignment = dtaLeft
      Date = 37711.4534573495
      Time = 37711.4534573495
      DateFormat = dfLong
      DateMode = dmComboBox
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Kind = dtkDate
      ParseInput = False
      ParentFont = False
      TabOrder = 0
    end
    object dtmNabGi: TDateTimePicker
      Left = 129
      Top = 96
      Width = 128
      Height = 21
      CalAlignment = dtaLeft
      Date = 37711.4534573495
      Time = 37711.4534573495
      DateFormat = dfLong
      DateMode = dmComboBox
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 2
    end
    object cbWon: TComboBox
      Left = 129
      Top = 128
      Width = 128
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 4
      Text = #47924#49884
      OnChange = cbWonChange
      Items.Strings = (
        #47924#49884
        #51208#49324
        #48152#50732#47548
        #50732#47548)
    end
    object cbUt: TComboBox
      Left = 129
      Top = 160
      Width = 128
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 5
      Text = '1'#50896#45800#50948
      Items.Strings = (
        '1'#50896#45800#50948
        '10'#50896#45800#50948
        '100'#50896#45800#50948
        '1,000'#50896#45800#50948
        '10,000'#50896#45800#50948)
    end
  end
  object acList: TActionList
    Images = imgBtn2
    object acPreview: TAction
      Caption = #48120#47532#48372#44592
      Hint = #52628#44032#54616#44592
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acPreviewExecute
    end
    object acPrint: TAction
      Caption = #52636#47141'(&P)'
      Hint = #52636#47141#54616#44592
      ImageIndex = 3
      OnExecute = acPrintExecute
    end
    object acClose: TAction
      Caption = #45803#44592'(&C)'
      Hint = #51333#47308#54616#44592
      ImageIndex = 5
      OnExecute = acCloseExecute
    end
  end
  object imgBtn2: TImageList
    Height = 32
    Width = 32
    Left = 8
    Top = 78
    Bitmap = {
      494C010107000900040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      00000000000036000000280000008000000060000000010020000000000000C0
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000005252
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000005252
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000DEDEDE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400DEDEDE009CCEFF009CCEFF00639CCE00000000006363CE00639CCE00639C
      CE00639CCE00639CCE0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400DEDEDE009CCEFF009CCEFF00639CCE00000000006363CE00639CCE00639C
      CE00639CCE00639CCE0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DEDEDE00DEDEDE0000000000A5A5A5000000DE00A5A5
      A500A5A5A500A5A5A500A5A5A500000000000000000000000000000000000000
      00000000000000000000212121005252520000000000FFCECE00000000000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF009CCEFF00FFFFFF009CCEFF00000000009CCEFF009CCEFF009CCEFF009CCE
      FF009CCEFF009CCEFF00639CCE00000000000000000000000000000000000000
      00000000000000000000212121005252520000000000FFCECE00000000000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF009CCEFF00FFFFFF009CCEFF00000000009CCEFF009CCEFF009CCEFF009CCE
      FF009CCEFF009CCEFF00639CCE00000000000000000000000000000000000000
      00000000000000000000212121005252520000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000DEDEDE00DEDEDE00DEDEDE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484005252520000000000FFCECE00000000000000
      0000000000000000000000000000000000005252520052525200FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF009CCEFF006363CE000000000000000000000000000000
      00000000000000000000848484005252520000000000FFCECE00000000000000
      0000000000000000000000000000000000005252520052525200FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF009CCEFF006363CE000000000000000000000000000000
      00000000000000000000848484005252520000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00000000000000000000000000000000000000000000000000000000008484
      84004242420084848400A5A5A5005252520021000000FF9C9C00000000000000
      000000000000000000000000000000000000000000009CCEFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00639CCE000000000000000000000000008484
      84004242420084848400A5A5A5005252520021000000FF9C9C00000000000000
      000000000000000000000000000000000000000000009CCEFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00639CCE000000000000000000000000008484
      84004242420084848400A5A5A5005252520021000000FF9C9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEDE
      DE00000000000000000000000000000000000000000000000000DEDEDE00DEDE
      DE00000000000000000000000000000000000000000000000000000000006363
      630084848400A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      000000000000000000000000000000000000212121009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF006363CE0000000000000000006363
      630084848400A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      000000000000000000000000000000000000212121009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF006363CE0000000000000000006363
      630084848400A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000DEDEDE00DEDE
      DE00DEDEDE000000000000000000DEDEDE00DEDEDE00DEDEDE0000000000DEDE
      DE00DEDEDE00000000000000000000000000848484000000000084848400A5A5
      A500A5A5A500A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000313100CECEFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF009CCEFF00639CCE000000000084848400A5A5
      A500A5A5A500A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000313100CECEFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF009CCEFF00639CCE000000000084848400A5A5
      A500A5A5A500A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00DEDEDE00DEDE
      DE00DEDEDE0000000000DEDEDE00DEDEDE00FFFFFF00FFFFFF00DEDEDE000000
      0000DEDEDE00DEDEDE0000000000000000004242420084848400A5A5A500C6C6
      C600C6C6C600A5A5A500A5A5A500525252000000000052525200FF9C9C00FFCE
      CE0000000000000000000000000000000000313163009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF009CCEFF006363CE0000000000C6C6
      C600C6C6C600A5A5A500A5A5A500525252000000000052525200FF9C9C00FFCE
      CE0000000000000000000000000000000000313163009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF009CCEFF006363CE0000000000C6C6
      C600C6C6C600A5A5A500A5A5A500525252000000000052525200FF9C9C00FFCE
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000DEDEDE00DEDE
      DE00DEDEDE0000000000DEDEDE00A5A5A500DEDEDE00FFFFFF00DEDEDE000000
      0000DEDEDE00DEDEDE00DEDEDE000000000084848400A5A5A500C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A500525252002100000031313100FF9C9C00FFCE
      CE000000000000000000000000000000000073737300CEFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00639CCE0000000000C6C6
      C600C6C6C600C6C6C600A5A5A500525252002100000031313100FF9C9C00FFCE
      CE000000000000000000000000000000000073737300CEFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00639CCE0000000000C6C6
      C600C6C6C600C6C6C600A5A5A500525252002100000031313100FF9C9C00FFCE
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEDE
      DE00DEDEDE0000000000DEDEDE00A5A5A500A5A5A500DEDEDE00DEDEDE000000
      0000DEDEDE00DEDEDE0000000000A5A5A500C6C6C600CECECE00C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A50052525200000000000000000052525200FF9C
      9C00FFCECE00000000000000000000000000737373009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF006363CE000000
      0000C6C6C600C6C6C600A5A5A50052525200000000000000000052525200FF9C
      9C00FFCECE00000000000000000000000000737373009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF006363CE000000
      0000C6C6C600C6C6C600A5A5A50052525200000000000000000052525200FF9C
      9C00FFCECE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DEDEDE00DEDEDE0000000000DEDEDE00DEDEDE00DEDEDE0000000000DEDE
      DE00DEDEDE0000000000CECECE00CECECE00CECECE00C6C6C600CECECE00CECE
      CE00C6C6C600C6C6C600A5A5A50052525200000000008484840000000000FF9C
      9C00FFCECE0000000000000000000000000063639C00CECEFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF0000000000FFFFFF009CCEFF00639CCE006363
      CE0000000000C6C6C600A5A5A50052525200000000008484840000000000FF9C
      9C00FFCECE0000000000000000000000000063639C00CECEFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF00FFFFFF009CCEFF0000000000FFFFFF009CCEFF00639CCE006363
      CE0000000000C6C6C600A5A5A50052525200000000008484840000000000FF9C
      9C00FFCECE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000DEDEDE00DEDEDE00000000000000000000000000DEDEDE00DEDE
      DE0000000000DEDEDE00DEDEDE00CECECE00CECECE00CECECE00C6C6C600C6C6
      C600CECECE00C6C6C600A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE00000000000000000063639C00CEFFFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF009CCEFF00639C
      CE0000000000C6C6C600A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE00000000000000000063639C00CEFFFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCE
      FF00FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF009CCEFF00639C
      CE0000000000C6C6C600A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C6C6
      C6000000000000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE000000
      0000DEDEDE00CECECE00CECECE00DEDEDE00CECECE00CECECE00CECECE00CECE
      CE00C6C6C600CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE000000000000000000639C9C00CECEFF009CCEFF000000
      00009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF009CCEFF00639CCE000000000000000000FFFFFF009CCEFF009CCE
      FF0000000000CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE000000000000000000639C9C00CECEFF009CCEFF000000
      00009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFFFF009CCEFF00FFFF
      FF009CCEFF009CCEFF00639CCE000000000000000000FFFFFF009CCEFF009CCE
      FF0000000000CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C6C6
      C60000000000CECECE0000000000DEDEDE00DEDEDE00DEDEDE0000000000DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDEDE00CECECE00CECE
      CE00CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE0000000000639CCE00F7FFFF009CCEFF004242
      4200FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE0000000000000000005252
      5200CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE0000000000639CCE00F7FFFF009CCEFF004242
      4200FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE0000000000000000005252
      5200CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      840000000000DEDEDE00DEDEDE0000000000DEDEDE0000000000DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECECE00CECECE00DEDEDE00CECE
      CE00CECECE00CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE0000000000639CCE00F7FFFF009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000CECECE00CECECE00DEDEDE00CECE
      CE00CECECE00CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE0000000000639CCE00F7FFFF009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000CECECE00CECECE00DEDEDE00CECE
      CE00CECECE00CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00F7FFFF00DEDEDE0000000000DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECECE00DEDE
      DE00CECECE00CECECE00A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE00639CCE00F7FFFF009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00CECECE00DEDE
      DE00CECECE00CECECE00A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE00639CCE00F7FFFF009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00CECECE00DEDE
      DE00CECECE00CECECE00A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6000000
      0000FFFFFF00F7FFFF00DEDEDE00F7FFFF00F7FFFF00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00DEDEDE00CECECE00A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE0063639C00FFFFFF009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00DEDEDE00CECE
      CE00DEDEDE00CECECE00A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE0063639C00FFFFFF009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00DEDEDE00CECE
      CE00DEDEDE00CECECE00A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400FFFFFF00F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FFFF00F7FFFF00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00CECECE00DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C0031316300C6C6C6009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00CECECE00DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C0031316300C6C6C6009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00CECECE00DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C60000000000FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FF
      FF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C0000000000313163009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C0000000000313163009CCEFF003131
      6300FFFFFF009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDE
      DE00F7FFFF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00F7FFFF00F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF008484840021212100212121000000000000000000313163004242
      4200C6C6C6009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00F7FFFF00F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF008484840021212100212121000000000000000000313163004242
      4200C6C6C6009CCEFF00639CCE0000000000FFFFFF009CCEFF00639CCE000000
      0000FFFFFF009CCEFF00639CCE0000000000DEDEDE00DEDEDE00F7FFFF00F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF008484840021212100212121000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE0000000000FFFFFF00FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00DEDEDE00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      840021000000212121008484840000000000DEDEDE0000000000FFFFFF00FFFF
      FF00424242009CCEFF004242420000000000FFFFFF009CCEFF00639CCE000000
      000000000000FFFFFF0063639C0000000000F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      840021000000212121008484840000000000DEDEDE0000000000FFFFFF00FFFF
      FF00424242009CCEFF004242420000000000FFFFFF009CCEFF00639CCE000000
      000000000000FFFFFF0063639C0000000000F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      8400210000002121210084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006363630000000000FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00A5A5A500424242004242420042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000006363630000000000FFFFFF00F7FF
      FF00A5A5A50042424200A5A5A5003131310063639C009CCEFF00000000000000
      0000C6C6C600000000005252520042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000006363630000000000FFFFFF00F7FF
      FF00A5A5A50042424200A5A5A5003131310063639C009CCEFF00000000000000
      0000C6C6C600000000005252520042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00A5A5A5004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      0000000000000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00525252003131310063639C004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      0000000000000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00525252003131310063639C004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A5A5A500636363003131310000000000000000000000
      0000000000003131310063636300000000000000000000000000A5A5A5006363
      63000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      00008484840000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      00000000000000000000000000000000000000000000FFFFFF0063FFFF0063FF
      FF0063FFFF0063FFFF0063FFFF0063FFFF0063FFFF0063FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      000000000000000000000000000000000000000000000000000000000000A5A5
      A500636363000000000052525200A5A5A500CECECE00DEDEDE00FFFFFF00FFFF
      FF00DEDEDE00CECECE00A5A5A50063636300000000000000000063636300A5A5
      A500FFFFFF00FFFFFF00000000000000000000000000FFCECE00000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A5A5A50000000000A5A5A50000000000A5A5A50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCECE00000000000000
      00000000000000000000000000000000000000000000FFFFFF00CEFFFF00CEFF
      FF00CEFFFF00CEFFFF00CEFFFF00CEFFFF00CEFFFF0063FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000212121005252520000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      000052525200CECECE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0052525200636363005252520000000000FFCECE00000000000000
      000000000000000000000000000000000000000000000000000063636300FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF006363630000000000212121005252520000000000FFCECE00000000000000
      0000000000000000000000000000000000000000000000000000A5A5A500DEDE
      DE0000000000FFFFFF00A5A5A50000000000DEDEDE00A5A5A500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000212121005252520000000000FFCECE00000000000000
      00000000000000000000000000000000000000000000FFFFFF00000000000000
      0000000000000000000000000000000000000000000063FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484005252520000000000FFCECE00000000000000
      000000000000000000000000000000000000000000008484840000000000CECE
      CE00FFFFFF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000848484005252520000000000FFCECE00000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000000000000000000000000000FFFFFF0000000000FFFF
      FF0000000000FFFFFF0000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000005252520000000000FFCECE00000000000000
      00000000000000000000000000000000000000000000A5A5A500DEDEDE000000
      0000FFFFFF00A5A5A50000000000FFFFFF00FFFFFF00DEDEDE00A5A5A5000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484005252520000000000FFCECE00000000000000
      00000000000000000000000000000000000000000000FFFFFF00CEFFFF00CEFF
      FF00CEFFFF00CEFFFF00CEFFFF00CEFFFF00CEFFFF0063FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84004242420084848400A5A5A5005252520021000000FF9C9C00000000000000
      0000000000000000000000000000000000000000000000000000CECECE00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF000000
      0000FFFFFF0000000000A5A5A5005252520021000000FF9C9C00000000000000
      00000000000000000000000000000000000000000000FFFFFF00000000000000
      0000FFFFFF00FFFFFF00000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000000000000000000000FFFFFF00FFFFFF000000
      000000000000FFFFFF00000000005252520021000000FF9C9C00000000000000
      000000000000000000000000000000000000DEDEDE000000000000000000FFFF
      FF00A5A5A50000000000FFFFFF00FFFFFF0000000000FFFFFF00DEDEDE00A5A5
      A500000000000000000000000000000000000000000000000000000000008484
      84004242420084848400A5A5A5005252520021000000FF9C9C00000000000000
      00000000000000000000000000000000000000000000FFFFFF00000000000000
      0000000000000000000000000000000000000000000063FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000006363
      630084848400A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      0000000000000000000000000000000000006363630052525200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0063636300CECECE006363
      6300FFFFFF0052525200636363005252520000000000FF9C9C00FFCECE000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00000000006363
      63008484840000000000A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000000000A5A5A500FFFFFF00A5A5
      A50000000000FFFFFF00FFFFFF0000000000FFFFFF0000000000FFFFFF00DEDE
      DE00A5A5A50000000000000000000000000000000000CECECE00000000006363
      630084848400A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000000000FFFFFF00CEFFFF00CEFF
      FF00CEFFFF00CEFFFF00CEFFFF00CEFFFF00CEFFFF0063FFFF00000000000000
      000000000000000000000000000000000000848484000000000084848400A5A5
      A500A5A5A500A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000000000CECECE00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF006363630031313100FFFFFF00FFFFFF00FFFFFF00CECE
      CE0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00CECECE0000000000CECE
      CE00FFFFFF00CECECE00000000005252520000000000FF9C9C00FFCECE000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF0000000000FFFFFF00FFFFFF00000000000000
      000000000000FFFFFF00FFFFFF0000000000FFFFFF000000000084848400A5A5
      A500A5A5A500A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000000000FFFFFF00A5A5A5000000
      0000FFFFFF00FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFF
      FF00DEDEDE00A5A5A5000000000000000000848484000000000084848400A5A5
      A500A5A5A500A5A5A500A5A5A5005252520000000000FF9C9C00FFCECE000000
      00000000000000000000000000000000000000000000FFFFFF00CEFFFF00CEFF
      FF000000DE000000DE000000DE00CEFFFF00CEFFFF0063FFFF00000000000000
      0000000000000000000084848400000000004242420084848400A5A5A500C6C6
      C600C6C6C600A5A5A500A5A5A500525252000000000052525200FF9C9C00FFCE
      CE000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00A5A5A5000000000031313100FFFFFF00FFFFFF00FFFFFF00DEDE
      DE000000000000000000FFFFFF00FFFFFF000000000000000000000000000000
      000000000000FFFFFF0000000000525252000000000052525200FF9C9C00FFCE
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000084848400A5A5A500C6C6
      C600C6C6C600A5A5A500A5A5A500525252000000000052525200FF9C9C00FFCE
      CE000000000000000000000000000000000000000000A5A5A50000000000FFFF
      FF00FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFFFF000000
      0000FFFFFF00DEDEDE0000000000000000004242420084848400A5A5A500C6C6
      C600C6C6C600A5A5A500A5A5A500525252000000000052525200FF9C9C00FFCE
      CE000000000000000000000000000000000000000000FFFFFF00CEFFFF000000
      DE000000DE000000DE000000DE000000DE00CEFFFF0063FFFF00000000000000
      0000000000000000000000000000000000000000000000000000C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A500525252002100000031313100FF9C9C00FFCE
      CE000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00CECECE00313131000000000031313100FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000052525200FFFFFF00FFFFFF00CECECE0000000000CECE
      CE00FFFFFF00FFFFFF0000000000525252002100000031313100FF9C9C00FFCE
      CE00000000000000000000000000000000000000000000000000000000000000
      00000000000052525200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0052525200C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A500525252002100000031313100FF9C9C00FFCE
      CE0000000000000000000000000000000000DEDEDE0000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFF
      FF0000000000FFFFFF00000000008484840084848400A5A5A500C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A500525252002100000031313100FF9C9C00FFCE
      CE000000000000000000000000000000000000000000FFFFFF000000DE000000
      DE00CEFFFF00CEFFFF00CEFFFF000000DE000000DE00CEFFFF0000000000DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE0000000000C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A50052525200000000000000000052525200FF9C
      9C00FFCECE0000000000000000000000000000000000CECECE00FFFFFF00FFFF
      FF0063636300000000000000000052525200FFFFFF00FFFFFF00000000000000
      0000FFFFFF00CECECE0000000000FFFFFF00FFFFFF0063636300CECECE006363
      6300FFFFFF00CECECE000000000052525200000000000000000052525200FF9C
      9C00FFCECE000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000FFFFFF00FFFFFF0000000000C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A50052525200000000000000000052525200FF9C
      9C00FFCECE0000000000000000000000000000000000FFFFFF00FFFFFF00A5A5
      A500DEDEDE00FFFFFF00FFFFFF0000000000FFFFFF00A5A5A500FFFFFF000000
      0000FFFFFF000000000084848400A5A5A500C6C6C600CECECE00C6C6C600C6C6
      C600C6C6C600C6C6C600A5A5A50052525200000000000000000052525200FF9C
      9C00FFCECE0000000000000000000000000000000000FFFFFF000000DE000000
      DE00CEFFFF00CECECE00CECECE00CEFFFF000000DE000000DE00000000000000
      00000000000000000000F7FFFF00F7FFFF00DEDEDE0000000000CECECE00CECE
      CE00C6C6C600C6C6C600A5A5A50052525200000000008484840000000000FF9C
      9C00FFCECE000000000000000000000000006363630052525200FFFFFF00FFFF
      FF0063636300000000000000000063636300FFFFFF00FFFFFF00525252000000
      0000CECECE00CECECE0052525200FFFFFF00FFFFFF0000000000FFFFFF000000
      0000FFFFFF00525252000000000052525200000000008484840000000000FF9C
      9C00FFCECE000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000FFFFFF00FFFFFF0000000000CECECE00CECE
      CE00C6C6C600C6C6C600A5A5A50052525200000000008484840000000000FF9C
      9C00FFCECE000000000000000000000000000000000000000000FFFFFF000000
      0000A5A5A500DEDEDE00FFFFFF00FFFFFF00A5A5A500DEDEDE00A5A5A500FFFF
      FF0000000000A5A5A500CECECE00CECECE00CECECE00C6C6C600CECECE00CECE
      CE00C6C6C600C6C6C600A5A5A50052525200000000008484840000000000FF9C
      9C00FFCECE0000000000000000000000000000000000FFFFFF000000DE000000
      DE00F7FFFF00F7FFFF00F7FFFF00CECECE000000DE000000DE0000000000F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDEDE0000000000C6C6C600C6C6
      C600CECECE00C6C6C600A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE0000000000000000000000000000000000CECECE00FFFF
      FF00CECECE006363630063636300CECECE00FFFFFF00FFFFFF00CECECE005252
      52000000000052525200CECECE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00CECECE0000000000A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE0000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000C6C6C600C6C6
      C600CECECE00C6C6C600A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE000000000000000000000000000000000000000000FFFF
      FF0000000000A5A5A500DEDEDE00FFFFFF00FFFFFF00A5A5A500FFFFFF000000
      0000CECECE00DEDEDE00DEDEDE00CECECE00CECECE00CECECE00C6C6C600C6C6
      C600CECECE00C6C6C600A5A5A5005252520000000000FF9C9C00000021005252
      5200FF9C9C00FFCECE00000000000000000000000000000000000000DE000000
      DE00000000000000000000000000000000000000DE000000DE00000000000000
      00000000000000000000F7FFFF00F7FFFF00DEDEDE0000000000CECECE00CECE
      CE00C6C6C600CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE000000000000000000000000000000000000000000CECE
      CE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CECE
      CE0000000000CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE0000000000000000000000000000000000000000000000
      00000000000052525200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0052525200CECECE00CECE
      CE00C6C6C600CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE0000000000000000000000000000000000000000000000
      0000FFFFFF0000000000A5A5A500DEDEDE00FFFFFF00FFFFFF0000000000DEDE
      DE00DEDEDE00CECECE00CECECE00DEDEDE00CECECE00CECECE00CECECE00CECE
      CE00C6C6C600CECECE00A5A5A5005252520021000000FF9C9C00848484000000
      0000FF9C9C00FFCECE00000000000000000000002100FFFFFF000000FF000000
      FF00DEDEDE00F7FFFF00DEDEDE00CECECE000000FF000000FF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDEDE0000000000CECECE00CECE
      CE00CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE00000000000000000000000000000000000000
      000052525200CECECE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CECECE00525252000000
      0000CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE00000000000000000000000000000000000000
      000000000000CECECE0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000DEDEDE00CECECE00CECE
      CE00CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE0000000000000000000000000000000000C6C6
      C60000000000FFFFFF0000000000FFFFFF00FFFFFF0000000000DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDEDE00CECECE00CECE
      CE00CECECE00C6C6C600A5A5A5005252520000000000FFCECE00FF9C9C000000
      000052525200FF9C9C00FFCECE000000000000002100FFFFFF000000FF000000
      FF00DEDEDE00F7FFFF00DEDEDE00CECECE000000FF000000FF00F7FFFF00F7FF
      FF0000000000000000000000000000000000DEDEDE0000000000DEDEDE00CECE
      CE00CECECE00CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE00000000000000000000000000000000008484
      840063636300525252000000000052525200A5A5A500CECECE00DEDEDE00FFFF
      FF00FFFFFF00DEDEDE00CECECE0052525200000000005252520063636300CECE
      CE00CECECE00CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE00000000000000000000000000000000008484
      84000000000000000000FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF0000000000DEDEDE00CECE
      CE0000000000CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE00000000000000000000000000000000008484
      84000000000000000000FFFFFF00FFFFFF0000000000DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECECE00CECECE00DEDEDE00CECE
      CE00CECECE00CECECE00A5A5A5005252520000000000FFFFFF00FF9C9C008484
      840000000000FF9C9C00FFCECE000000000000002100FFFFFF000000FF000000
      FF00DEDEDE00F7FFFF00DEDEDE00CECECE000000FF000000FF00F7FFFF00F7FF
      FF00000000000000FF000000FF0000000000DEDEDE0000000000CECECE00DEDE
      DE00CECECE00CECECE00A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE000000000000000000000000000000
      000084848400FFFFFF00F7FFFF00636363005252520031313100000000000000
      000000000000313131005252520063636300DEDEDE00DEDEDE00CECECE00DEDE
      DE00CECECE00CECECE00A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE000000000000000000FFFFFF000000
      000000000000FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF00000000000000
      0000FFFFFF0000000000A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE000000000000000000000000000000
      000084848400FFFFFF000000000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECECE00DEDE
      DE00CECECE00CECECE00A5A5A5005252520000000000FFCECE00FFFFFF00FF9C
      9C000000000052525200FF9C9C00FFCECE0000002100FFFFFF000000FF000000
      FF00DEDEDE00F7FFFF00DEDEDE00CECECE00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00000000000000FF000000FF0000000000DEDEDE0000000000DEDEDE00CECE
      CE00DEDEDE00CECECE00A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE000000000000000000C6C6C6000000
      0000FFFFFF00F7FFFF00DEDEDE00F7FFFF00F7FFFF00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00DEDEDE00CECECE00A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000F7FFFF00F7FFFF0052525200000000000000
      00000000000052525200DEDEDE00DEDEDE0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE000000000000000000C6C6C6000000
      0000FFFFFF00F7FFFF00DEDEDE00F7FFFF00F7FFFF00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00DEDEDE00CECECE00A5A5A5005252520000000000FFFFFF00FFCECE00FF9C
      9C008484840000000000FF9C9C00FFCECE0000002100FFFFFF000000FF000000
      FF00DEDEDE00F7FFFF00DEDEDE00CECECE00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF0000000000000000000000000000000000DEDEDE0000000000DEDEDE00DEDE
      DE00CECECE00DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C000000000000000000000000008484
      8400FFFFFF00F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FFFF00F7FFFF00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00CECECE00DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C000000000000000000000000006363
      6300FFFFFF0000000000F7FFFF00DEDEDE00DEDEDE00F7FFFF00F7FFFF00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE0000000000FFFFFF006363
      630000000000DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C000000000000000000000000008484
      8400FFFFFF00F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FFFF00F7FFFF00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00CECECE00DEDEDE00DEDEDE005252520000000000FFCECE00FFFFFF00FFCE
      CE00FF9C9C000000000031313100FF9C9C0000002100FFFFFF000000FF000000
      FF00DEDEDE00FFFFFF00DEDEDE00CECECE00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000DEDEDE00DEDE
      DE00DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C0000000000C6C6C60000000000FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FF
      FF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C0000000000C6C6C600000000000000
      0000FFFFFF00FFFFFF0000000000F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FF
      FF00DEDEDE00DEDEDE00DEDEDE00DEDEDE0000000000FFFFFF00FFFFFF000000
      0000DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C0000000000C6C6C60000000000FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDEDE00DEDEDE00F7FF
      FF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00F7FFFF00FFFFFF0000000000A5A5A500FFFFFF00FFCECE00FFFF
      FF00FFCECE00FF9C9C0000000000FF9C9C0000002100000021000000FF000000
      FF00000021000000210000002100000021000000210000002100000021000000
      2100000021000000000000000000000000000000000000000000F7FFFF00F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF00848484002121210021212100000000000000000084848400FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDE
      DE00F7FFFF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00F7FFFF00F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF00848484002121210021212100000000000000000084848400FFFF
      FF000000000000000000F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDE
      DE00F7FFFF00DEDEDE00DEDEDE00DEDEDE00DEDEDE000000000000000000F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF00848484002121210021212100000000000000000084848400FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00DEDE
      DE00F7FFFF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00F7FFFF00F7FF
      FF00FFFFFF00C6C6C60000000000A5A5A500FFFFFF00FFCECE00FFFFFF00FFCE
      CE00FFFFFF00848484002121210021212100DEDEDE0000000000FFFFFF000000
      FF000000FF000000FF000000FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00DEDEDE00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      840021000000212121008484840000000000DEDEDE0000000000FFFFFF00FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00DEDEDE00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      840021000000212121008484840000000000DEDEDE0000000000FFFFFF00FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00DEDEDE00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      840021000000212121008484840000000000DEDEDE0000000000FFFFFF00FFFF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00DEDEDE00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF00FFFF
      FF00636363000000000073737300FFFFFF00FFCECE00FFFFFF00FFCECE008484
      8400210000002121210084848400000000006363630000000000FFFFFF00F7FF
      FF000000FF000000FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00A5A5A500424242004242420042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000006363630000000000FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00A5A5A500424242004242420042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000006363630000000000FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00A5A5A500424242004242420042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000006363630000000000FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00A5A5A500424242004242420042424200F7FFFF00FFFFFF00C6C6C6000000
      000031313100A5A5A500FFFFFF00FFCECE00FFFFFF0084848400212121002121
      2100848484000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00A5A5A5004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      0000000000000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00A5A5A5004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      0000000000000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00A5A5A5004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      0000000000000000000000000000000000000000000084848400FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00A5A5A5004242
      420073737300FFCECE00FFCECE00424242000000000000000000000000006363
      6300FFFFFF00FFFFFF00FFCECE00FFFFFF002121210000000000848484000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00FFFFFF00FFFFFF004242420052525200FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE0031313100A5A5A500FFFFFF00FFFF
      FF00FFCECE00FFFFFF00FFFFFF00000000008484840000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00F7FF
      FF00F7FFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A50042424200FFCECE00FFFF
      FF00FFCECE00FFFFFF00FFCECE00FFFFFF00FFFFFF00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0084848400000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00A5A5A500000000000000000031313100FFFFFF00FFCE
      CE00FFFFFF00FFCECE00FFFFFF00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFCECE00FFFFFF0031313100848484000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00DEDE
      DE00A5A5A500000000000000000063636300FFCECE00FFFFFF00FFCECE00FFFF
      FF00FF9C9C00FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFCECE00FFCE
      CE00FFFFFF00FFFFFF0000000000C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000063636300FFFFFF00FFCECE00FFFFFF00FFCECE00C6C6C6000000
      000000000000CE636300FF9C9C00FF9C9C00FFCECE00FFCECE00FFCECE00FFFF
      FF00A5A5A5002121210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFCECE00FFFFFF00C6C6C60052525200000000000000
      00008484840000000000CE636300FF9C9C00FF9C9C00FF9C9C00A5A5A5000000
      000000000000C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00C6C6C600212121002121210084848400000000000000
      0000000000008484840000000000CE636300A5A5A5000000000031313100C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002121210052525200848484000000000000000000000000000000
      00000000000000000000848484000000000031313100C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000600000000100010000000000000600000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FEFFFF3FE003FF3FE003FF3F00000000
      9C00FE3FC001FE3FC001FE3F000000008800FC3F8000FC3F8000FC3F00000000
      C000F83F0000783F0000783F00000000E00FE03F0000603F0000603F00000000
      C007C01F0000001F0000001F000000008003001F0000001F0000001F00000000
      0000000F0000000F0000000F000000008000000F0000000F0000000F00000000
      C0000007000000070000000700000000E0000007000000070000000700000000
      F0000003000000030000000300000000E0000003000000030000000300000000
      E0000001000000010000000100000000E0000001000000010000000100000000
      E0000000000000000000000000000000C0000000000000000000000000000000
      C000000000000000000000000000000080000000800000008000000000000000
      8000000080000000800000000000000000000001000000010000000100000000
      000000070000000700000007000000000000001F0000001F0000001F00000000
      0000007F0000007F0000007F00000000000000FF000000FF000000FF00000000
      000000FF000000FF000000FF00000000000000FF000000FF000000FF00000000
      000001FF000001FF000001FF00000000F01003FFF01003FFF01003FF00000000
      F0380FFFF0380FFFF0380FFF00000000F0FC3FFFF0FC3FFFF0FC3FFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF00000000001FFF3FFC01C13FC3FF873FF07FFF3F
      001FFE3FE000003FC3FF863FC03FFE3F001FFC3FC000003F8783C03F801FFC3F
      001FF83F8000003F0301803F000FF83F001FE03F8000003F0101003F0007E03F
      001FC01F0000001FB000001F0003801F001F001F0000001FF800001F0001001F
      001C000F0000000FFC00000F0000000F0000000F0000000FF800000F0000000F
      0000000700000007F8000007000000070000000700000007F800000780000007
      0000000380000003F8000003C000000300000003C0000003F0000003E0000003
      00000001E0000001F0000001E000000100000001E0000001C0000001E0000001
      00000000E000000080000000E000000000000000C000000080000000C0000000
      00000000C0000000C0000000C000000000000000800000008000000080000000
      0000000080000000800000008000000000000001000000010000000100000001
      000000070000000700000007000000070000001F0000001F0000001F0000001F
      0000007F0000007F0000007F0000007F000000FF000000FF000000FF000000FF
      000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF
      000001FF000001FF000001FF000001FFF01003FFF01003FFF01003FFF01003FF
      F0380FFFF0380FFFF0380FFFF0380FFFF0FC3FFFF0FC3FFFF0FC3FFFF0FC3FFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object qyTp: TQuery
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BTP'
      'WHERE PRJCODE=:PRJCODE'
      'ORDER BY GIRONO')
    Left = 64
    Top = 65535
    ParamData = <
      item
        DataType = ftString
        Name = 'PRJCODE'
        ParamType = ptUnknown
      end>
  end
  object qyOrder: TQuery
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BTP'
      'WHERE PRJCODE=:PRJCODE'
      'ORDER BY GIRONO')
    Left = 304
    Top = 65535
    ParamData = <
      item
        DataType = ftString
        Name = 'PRJCODE'
        ParamType = ptUnknown
      end>
  end
end
