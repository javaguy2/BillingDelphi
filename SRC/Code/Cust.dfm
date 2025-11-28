inherited fmList1: TfmList1
  Caption = 'fmList1'
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited dgList: TDBGrid
    Columns = <
      item
        Expanded = False
        FieldName = 'PRJCODE'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TPCODE'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TPNAME'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REG_NO'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GIRONO'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TEL_NO'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ADDRESS'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USER_PART'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USER_NAME'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEF_AMOUNT'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'AS_AMOUNT'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'AMOUNT_KIND'
        Title.Alignment = taCenter
        Visible = True
      end>
  end
  inherited Panel1: TPanel
    inherited pnFind: TPanel
      inherited cbFind: TComboBox
        Items.Strings = (
          #51204' '#52404' '#44160' '#49353
          #54532' '#47196' '#51229' '#53944
          #44144#47000#52376#53076#46300
          #44144' '#47000' '#52376' '#47749
          #51648' '#47196' '#48264' '#54840)
      end
    end
  end
  inherited ds: TDataSource
    DataSet = qyTp
  end
  inherited acList: TActionList
    inherited acInsert: TAction
      OnExecute = acInsertExecute
    end
    inherited acModify: TAction
      OnExecute = acModifyExecute
    end
    inherited acDelete: TAction
      OnExecute = acDeleteExecute
    end
    inherited acPrint: TAction
      OnExecute = acPrintExecute
    end
    inherited acSearch: TAction
      OnExecute = acSearchExecute
    end
  end
  object qyTp: TQuery
    Active = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BTP'
      'ORDER BY PRJCODE, TPCODE')
    Left = 192
    Top = 112
    object qyTpPRJCODE: TStringField
      DisplayLabel = #54532#47196#51229#53944
      DisplayWidth = 4
      FieldName = 'PRJCODE'
      Origin = 'DB.B2BTP.PRJCODE'
      Size = 4
    end
    object qyTpTPCODE: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'TPCODE'
      Origin = 'DB.B2BTP.TPCODE'
      Size = 5
    end
    object qyTpTPNAME: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'TPNAME'
      Origin = 'DB.B2BTP.TPNAME'
      Size = 30
    end
    object qyTpREG_NO: TStringField
      DisplayLabel = #49324#50629#51088#48264#54840
      FieldName = 'REG_NO'
      Origin = 'DB.B2BTP.REG_NO'
      EditMask = 'ccc-cc-ccccc;0;'
      Size = 10
    end
    object qyTpBOSS_NAME: TStringField
      DisplayLabel = #45824#54364#51088
      DisplayWidth = 20
      FieldName = 'BOSS_NAME'
      Origin = 'DB.B2BTP.BOSS_NAME'
    end
    object qyTpTEL_NO: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'TEL_NO'
      Origin = 'DB.B2BTP.TEL_NO'
      EditMask = 'ccc)cccc-cccc;0;'
      Size = 12
    end
    object qyTpFAX_NO: TStringField
      DisplayLabel = #54057#49828#48264#54840
      FieldName = 'FAX_NO'
      Origin = 'DB.B2BTP.FAX_NO'
      EditMask = 'ccc)cccc-cccc;0;'
      Size = 12
    end
    object qyTpADDRESS: TStringField
      DisplayLabel = #51452#49548
      FieldName = 'ADDRESS'
      Origin = 'DB.B2BTP.ADDRESS'
      Size = 60
    end
    object qyTpUSER_PART: TStringField
      DisplayLabel = #45812#45817#51088#48512#49436
      FieldName = 'USER_PART'
      Origin = 'DB.B2BTP.USER_PART'
    end
    object qyTpUSER_NAME: TStringField
      DisplayLabel = #45812#45817#51088#51060#47492
      FieldName = 'USER_NAME'
      Origin = 'DB.B2BTP.USER_NAME'
    end
    object qyTpUSER_EMAIL: TStringField
      DisplayLabel = #45812#45817#51088'EMAIL'
      FieldName = 'USER_EMAIL'
      Origin = 'DB.B2BTP.USER_EMAIL'
      Size = 30
    end
    object qyTpZIPCODE: TStringField
      DisplayLabel = #50864#54200#48264#54840
      FieldName = 'ZIPCODE'
      Origin = 'DB.B2BTP.ZIPCODE'
      EditMask = 'ccc-ccc;0;'
      Size = 6
    end
    object qyTpRECV_ZIPCODE: TStringField
      DisplayLabel = #52397#44396#51648'-'#50864#54200#48264#54840
      FieldName = 'RECV_ZIPCODE'
      Origin = 'DB.B2BTP.RECV_ZIPCODE'
      EditMask = 'ccc-ccc;0;'
      Size = 6
    end
    object qyTpRECV_ADDRESS: TStringField
      DisplayLabel = #52397#44396#51648'-'#51452#49548
      FieldName = 'RECV_ADDRESS'
      Origin = 'DB.B2BTP.RECV_ADDRESS'
      Size = 60
    end
    object qyTpDEF_AMOUNT: TFloatField
      DisplayLabel = #44592#48376#50836#44552
      FieldName = 'DEF_AMOUNT'
      Origin = 'DB.B2BTP.DEF_AMOUNT'
      DisplayFormat = '#,###;0;'
      EditFormat = '#,###;0;'
    end
    object qyTpAS_AMOUNT: TFloatField
      DisplayLabel = #50976#51648#48372#49688#47308
      FieldName = 'AS_AMOUNT'
      Origin = 'DB.B2BTP.AS_AMOUNT'
      DisplayFormat = '#,###;0;'
      EditFormat = '#,###;0;'
    end
    object qyTpGIRONO: TStringField
      DisplayLabel = #44256#44061#48264#54840
      FieldName = 'GIRONO'
      Origin = 'DB.B2BTP.GIRONO'
      Size = 12
    end
    object qyTpUPTAE: TStringField
      DisplayLabel = #50629#53468
      FieldName = 'UPTAE'
      Origin = 'DB.B2BTP.UPTAE'
      Size = 30
    end
    object qyTpJONGMOK: TStringField
      DisplayLabel = #51333#47785
      FieldName = 'JONGMOK'
      Origin = 'DB.B2BTP.JONGMOK'
      Size = 30
    end
    object qyTpAMOUNT_KIND: TStringField
      DisplayLabel = #50836#44552#51201#50857#44396#48516
      FieldName = 'AMOUNT_KIND'
      Origin = 'DB.B2BTP.AMOUNT_KIND'
      Size = 1
    end
  end
end
