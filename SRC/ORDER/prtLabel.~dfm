object fmPrtLabel: TfmPrtLabel
  Left = 342
  Top = 248
  Width = 696
  Height = 480
  Caption = 'fmPrtLabel'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object qrLabel: TQuickRep
    Left = 8
    Top = 0
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = fmOrder.qyTp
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
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 2
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      20
      2970
      160
      2100
      50
      50
      0)
    PrinterSettings.Copies = 1
    PrinterSettings.Duplex = True
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.OutputBin = Auto
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 100
    object DetailBand1: TQRBand
      Left = 19
      Top = 60
      Width = 378
      Height = 0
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
        0
        1000.125)
      BandType = rbDetail
    end
    object QRSubDetail1: TQRSubDetail
      Left = 19
      Top = 60
      Width = 378
      Height = 128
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
        338.666666666667
        1000.125)
      Master = qrLabel
      DataSet = qyTp
      PrintBefore = False
      PrintIfEmpty = True
      object QRDBText1: TQRDBText
        Left = 10
        Top = 12
        Width = 355
        Height = 39
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          103.1875
          26.4583333333333
          31.75
          939.270833333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = qyTp
        DataField = 'RECV_ADDRESS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
      object QRDBText2: TQRDBText
        Left = 10
        Top = 54
        Width = 355
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          26.4583333333333
          142.875
          939.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTp
        DataField = 'TPNAME'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 10
        Top = 78
        Width = 355
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          26.4583333333333
          206.375
          939.270833333333)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTp
        DataField = 'USER_NAME'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        OnPrint = QRDBText3Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 50
        Top = 103
        Width = 297
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          132.291666666667
          272.520833333333
          785.8125)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = qyTp
        DataField = 'RECV_ZIPCODE'
        OnPrint = QRDBText4Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
  end
  object qyTp: TQuery
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT TP.* FROM B2BTP TP'
      'WHERE TP.PRJCODE = :P0 AND TP.TPCODE=:P2')
    Top = 128
    ParamData = <
      item
        DataType = ftString
        Name = 'P0'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'P2'
        ParamType = ptUnknown
      end>
    object qyTpPRJCODE: TStringField
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP.PRJCODE'
      Size = 4
    end
    object qyTpTPCODE: TStringField
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP.TPCODE'
      Size = 5
    end
    object qyTpTPNAME: TStringField
      FieldName = 'TPNAME'
      Origin = 'DB.B2BTP.TPNAME'
      Size = 60
    end
    object qyTpREG_NO: TStringField
      FieldName = 'REG_NO'
      Origin = 'DB.B2BTP.REG_NO'
      Size = 10
    end
    object qyTpBOSS_NAME: TStringField
      FieldName = 'BOSS_NAME'
      Origin = 'DB.B2BTP.BOSS_NAME'
      Size = 40
    end
    object qyTpTEL_NO: TStringField
      FieldName = 'TEL_NO'
      Origin = 'DB.B2BTP.TEL_NO'
    end
    object qyTpFAX_NO: TStringField
      FieldName = 'FAX_NO'
      Origin = 'DB.B2BTP.FAX_NO'
    end
    object qyTpADDRESS: TStringField
      FieldName = 'ADDRESS'
      Origin = 'DB.B2BTP.ADDRESS'
      Size = 100
    end
    object qyTpUSER_PART: TStringField
      FieldName = 'USER_PART'
      Origin = 'DB.B2BTP.USER_PART'
    end
    object qyTpUSER_NAME: TStringField
      FieldName = 'USER_NAME'
      Origin = 'DB.B2BTP.USER_NAME'
      Size = 40
    end
    object qyTpUSER_TEL: TStringField
      FieldName = 'USER_TEL'
      Origin = 'DB.B2BTP.USER_TEL'
    end
    object qyTpUSER_ID: TStringField
      FieldName = 'USER_ID'
      Origin = 'DB.B2BTP.USER_ID'
      Size = 15
    end
    object qyTpUSER_EMAIL: TStringField
      FieldName = 'USER_EMAIL'
      Origin = 'DB.B2BTP.USER_EMAIL'
      Size = 60
    end
    object qyTpZIPCODE: TStringField
      FieldName = 'ZIPCODE'
      Origin = 'DB.B2BTP.ZIPCODE'
      Size = 6
    end
    object qyTpRECV_ZIPCODE: TStringField
      FieldName = 'RECV_ZIPCODE'
      Origin = 'DB.B2BTP.RECV_ZIPCODE'
      Size = 6
    end
    object qyTpRECV_ADDRESS: TStringField
      FieldName = 'RECV_ADDRESS'
      Origin = 'DB.B2BTP.RECV_ADDRESS'
      Size = 100
    end
    object qyTpDEF_AMOUNT: TFloatField
      FieldName = 'DEF_AMOUNT'
      Origin = 'DB.B2BTP.DEF_AMOUNT'
    end
    object qyTpAS_AMOUNT: TFloatField
      FieldName = 'AS_AMOUNT'
      Origin = 'DB.B2BTP.AS_AMOUNT'
    end
    object qyTpGIRONO: TStringField
      FieldName = 'GIRONO'
      Origin = 'DB.B2BTP.GIRONO'
      Size = 12
    end
    object qyTpUPTAE: TStringField
      FieldName = 'UPTAE'
      Origin = 'DB.B2BTP.UPTAE'
      Size = 60
    end
    object qyTpJONGMOK: TStringField
      FieldName = 'JONGMOK'
      Origin = 'DB.B2BTP.JONGMOK'
      Size = 60
    end
    object qyTpAMOUNT_KIND: TStringField
      FieldName = 'AMOUNT_KIND'
      Origin = 'DB.B2BTP.AMOUNT_KIND'
      Size = 1
    end
  end
end
