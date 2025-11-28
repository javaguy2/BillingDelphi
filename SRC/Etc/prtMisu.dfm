object fmPrtMisu: TfmPrtMisu
  Left = 298
  Top = 147
  Width = 329
  Height = 180
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = [biSystemMenu]
  Caption = #48120#49688' '#45236#50669' '#52636#47141#54616#44592
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 321
    Height = 153
    TabOrder = 0
    object ToolBar2: TToolBar
      Left = 63
      Top = 65
      Width = 196
      Height = 56
      Align = alNone
      AutoSize = True
      ButtonHeight = 52
      ButtonWidth = 64
      Caption = 'ToolBar2'
      EdgeBorders = [ebLeft, ebTop, ebRight, ebBottom]
      Flat = True
      Images = imgBtn2
      ParentShowHint = False
      ShowCaptions = True
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acInsert
        Caption = #48120' '#47532' '#48372' '#44592
        Grouped = True
      end
      object ToolButton3: TToolButton
        Left = 64
        Top = 0
        Action = acPrint
        Grouped = True
      end
      object ToolButton4: TToolButton
        Left = 128
        Top = 0
        Action = acClose
        Grouped = True
      end
    end
    object cbPrj: TComboBox
      Left = 63
      Top = 29
      Width = 195
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 1
      Text = #51204#52404#44160#49353
      Items.Strings = (
        #51204#52404#44160#49353
        #53076#46300#44160#49353
        '  '#47749' '#44160#49353)
    end
  end
  object qrMisu: TQuickRep
    Left = 200
    Top = 176
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = qrMisuBeforePrint
    DataSet = qyTmp1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE')
    Functions.DATA = (
      '0'
      '0'
      #39#39)
    Options = [LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      100
      2970
      100
      2100
      100
      100
      0)
    PrinterSettings.Copies = 1
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.OutputBin = Auto
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 100
    object TitleBand1: TQRBand
      Left = 38
      Top = 75
      Width = 718
      Height = 101
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        267.229166666667
        1899.70833333333)
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 292
        Top = 29
        Width = 133
        Height = 25
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          66.1458333333333
          772.583333333333
          76.7291666666667
          351.895833333333)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #48120#49688#44552' '#47532#49828#53944
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 15
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 69
        Width = 717
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          0
          182.5625
          1897.0625)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
      object QRLabel2: TQRLabel
        Left = 57
        Top = 77
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          150.8125
          203.729166666667
          211.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44144#47000#52376' '#49345#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape2: TQRShape
        Left = 0
        Top = 98
        Width = 717
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          0
          259.291666666667
          1897.0625)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
      object QRLabel3: TQRLabel
        Left = 241
        Top = 77
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          637.645833333333
          203.729166666667
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48120#49688#50900
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 361
        Top = 77
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          955.145833333334
          203.729166666667
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44277#44553#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 481
        Top = 77
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1272.64583333333
          203.729166666667
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#44032#49464#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 602
        Top = 77
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1592.79166666667
          203.729166666667
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54633#44228#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object SummaryBand1: TQRBand
      Left = 38
      Top = 252
      Width = 718
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.1458333333333
        1899.70833333333)
      BandType = rbSummary
      object QRExpr2: TQRExpr
        Left = 363
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          960.4375
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(qyTmp1.SUP_AMOUNT)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 482
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1275.29166666667
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(qyTmp1.VAT_AMOUNT)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 603
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1595.4375
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(qyTmp1.TAX_AMOUNT)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRLabel14: TQRLabel
        Left = 319
        Top = 4
        Width = 39
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          844.020833333333
          10.5833333333333
          103.1875)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633#44228' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape7: TQRShape
        Left = 244
        Top = 22
        Width = 472
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          645.583333333333
          58.2083333333333
          1248.83333333333)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
    end
    object qgMisu: TQRGroup
      Left = 38
      Top = 176
      Width = 718
      Height = 26
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = qgMisuBeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.7916666666667
        1899.70833333333)
      Expression = 'qyTmp1.TP_PRJCODE'
      FooterBand = QRBand1
      Master = qrMisu
      ReprintOnNewPage = False
      object qlPRJNAME: TQRLabel
        Left = 94
        Top = 4
        Width = 240
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          248.708333333333
          10.5833333333333
          635)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qlPRJNAME'
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel12: TQRLabel
        Left = 2
        Top = 4
        Width = 84
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          5.29166666666667
          10.5833333333333
          222.25)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54532#47196#51229#53944#47749' :'
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 37
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        97.8958333333333
        1899.70833333333)
      BandType = rbPageHeader
      object QRShape3: TQRShape
        Left = 0
        Top = 5
        Width = 717
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          0
          13.2291666666667
          1897.0625)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
      object QRLabel7: TQRLabel
        Left = 57
        Top = 13
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          150.8125
          34.3958333333333
          211.666666666667)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44144#47000#52376' '#49345#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape4: TQRShape
        Left = 0
        Top = 34
        Width = 717
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          0
          89.9583333333333
          1897.0625)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
      object QRLabel8: TQRLabel
        Left = 241
        Top = 13
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          637.645833333333
          34.3958333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48120#49688#50900
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 361
        Top = 13
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          955.145833333334
          34.3958333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44277#44553#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 481
        Top = 13
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1272.64583333333
          34.3958333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#44032#49464#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel11: TQRLabel
        Left = 602
        Top = 13
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1592.79166666667
          34.3958333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54633#44228#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object detMisu: TQRBand
      Left = 38
      Top = 202
      Width = 718
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = detMisuAfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.1458333333333
        1899.70833333333)
      BandType = rbDetail
      object QRDBText3: TQRDBText
        Left = 1
        Top = 4
        Width = 240
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          2.64583333333333
          10.5833333333333
          635)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTmp1
        DataField = 'TP_NAME'
        OnPrint = QRDBText3Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 243
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          642.9375
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTmp1
        DataField = 'APP_DATE'
        OnPrint = QRDBText7Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 362
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          957.791666666667
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTmp1
        DataField = 'SUP_AMOUNT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 482
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1275.29166666667
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTmp1
        DataField = 'VAT_AMOUNT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText12: TQRDBText
        Left = 602
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1592.79166666667
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTmp1
        DataField = 'TAX_AMOUNT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 227
      Width = 718
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.1458333333333
        1899.70833333333)
      BandType = rbGroupFooter
      object QRExpr1: TQRExpr
        Left = 363
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          960.4375
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(qyTmp1.SUP_AMOUNT)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 482
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1275.29166666667
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(qyTmp1.VAT_AMOUNT)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 603
        Top = 4
        Width = 115
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1595.4375
          10.5833333333333
          304.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(qyTmp1.TAX_AMOUNT)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 319
        Top = 4
        Width = 39
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          844.020833333333
          10.5833333333333
          103.1875)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#44228' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape5: TQRShape
        Left = 244
        Top = 0
        Width = 473
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          645.583333333333
          0
          1251.47916666667)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
      object QRShape6: TQRShape
        Left = 244
        Top = 22
        Width = 474
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.29166666666667
          645.583333333333
          58.2083333333333
          1254.125)
        Brush.Color = clBlack
        Shape = qrsRectangle
      end
    end
  end
  object imgBtn2: TImageList
    Height = 32
    Width = 32
    Left = 8
    Top = 56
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
  object acList: TActionList
    Images = imgBtn2
    Left = 8
    Top = 8
    object acInsert: TAction
      Caption = #48120#47532#48372#44592
      Hint = #45236#50669' '#48120#47532#48372#44592
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acPrint: TAction
      Caption = #52636#47141'(&P)'
      Hint = #45236#50669' '#52636#47141#54616#44592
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
  object qyTmp1: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      
        'SELECT APP_DATE,TP_PRJCODE, TP_TPCODE,TP_NAME, SUM(SUP_AMOUNT) S' +
        'UP_AMOUNT, SUM(VAT_AMOUNT) VAT_AMOUNT,'
      '   SUM(TAX_AMOUNT) TAX_AMOUNT '
      'FROM B2BTAX_LIST'
      'WHERE TAX_DIVI='#39'20'#39' AND TP_PRJCODE=:P0'
      'GROUP BY APP_DATE,TP_PRJCODE,TP_TPCODE, TP_NAME')
    Left = 272
    Top = 96
    ParamData = <
      item
        DataType = ftString
        Name = 'P0'
        ParamType = ptUnknown
      end>
    object qyTmp1APP_DATE: TStringField
      FieldName = 'APP_DATE'
      Origin = 'DB.B2BTAX_LIST.APP_DATE'
      Size = 6
    end
    object qyTmp1TP_PRJCODE: TStringField
      FieldName = 'TP_PRJCODE'
      Origin = 'DB.B2BTAX_LIST.TP_PRJCODE'
      Size = 4
    end
    object qyTmp1TP_TPCODE: TStringField
      FieldName = 'TP_TPCODE'
      Origin = 'DB.B2BTAX_LIST.TP_TPCODE'
      Size = 5
    end
    object qyTmp1TP_NAME: TStringField
      FieldName = 'TP_NAME'
      Origin = 'DB.B2BTAX_LIST.TP_NAME'
      Size = 60
    end
    object qyTmp1SUP_AMOUNT: TFloatField
      FieldName = 'SUP_AMOUNT'
      Origin = 'DB.B2BTAX_LIST.SUP_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyTmp1VAT_AMOUNT: TFloatField
      FieldName = 'VAT_AMOUNT'
      Origin = 'DB.B2BTAX_LIST.VAT_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
    object qyTmp1TAX_AMOUNT: TFloatField
      FieldName = 'TAX_AMOUNT'
      Origin = 'DB.B2BTAX_LIST.TAX_AMOUNT'
      DisplayFormat = '#,##0'
      EditFormat = '###0'
    end
  end
  object qyTmp: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      
        'SELECT TP_PRJCODE, TP_TPCODE, SUM(SUP_AMOUNT) SUP_AMOUNT, SUM(VA' +
        'T_AMOUNT) VAT_AMOUNT,'
      
        '            SUM(TOTAL_AMOUNT) TOTAL_AMOUNT ,COUNT(APP_DATE) NMON' +
        'TH'
      'FROM B2BTAX_LIST'
      'WHERE TAX_DIVI='#39'20'#39' '
      'GROUP BY TP_PRJCODE, TP_TPCODE')
    Left = 264
    Top = 8
  end
end
