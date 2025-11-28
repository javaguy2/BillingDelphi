inherited fmZipList: TfmZipList
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited dgList: TDBGrid
    Columns = <
      item
        Expanded = False
        FieldName = 'NSEQ'
        Title.Alignment = taCenter
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZIPCODE'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SIDO'
        Title.Alignment = taCenter
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GUGUN'
        Title.Alignment = taCenter
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DONG'
        Title.Alignment = taCenter
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RI'
        Title.Alignment = taCenter
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ST_BUNJI'
        Title.Alignment = taCenter
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ED_BUNJI'
        Title.Alignment = taCenter
        Visible = True
      end>
  end
  inherited Panel1: TPanel
    inherited pnFind: TPanel
      inherited cbFind: TComboBox
        ItemIndex = -1
        Text = #46041
        Items.Strings = (
          #51204#52404#44160#49353
          #50864#54200#48264#54840
          #49884'/'#46020
          #44396'/'#44400
          #46041)
      end
    end
  end
  inherited ds: TDataSource
    DataSet = qyZip
    Left = 128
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
  object qyZip: TQuery
    CachedUpdates = True
    DatabaseName = 'db'
    SQL.Strings = (
      'SELECT * FROM B2BZIPCODE'
      'ORDER BY NSEQ')
    UpdateObject = updZip
    Left = 200
    Top = 112
    object qyZipNSEQ: TFloatField
      DisplayLabel = #49692#49436
      FieldName = 'NSEQ'
      Origin = 'DB.B2BZIPCODE.NSEQ'
    end
    object qyZipZIPCODE: TStringField
      DisplayLabel = #50864#54200#48264#54840
      FieldName = 'ZIPCODE'
      Origin = 'DB.B2BZIPCODE.ZIPCODE'
      EditMask = 'CCC-CCC;0;'
      Size = 7
    end
    object qyZipSIDO: TStringField
      DisplayLabel = #49884'/'#46020
      FieldName = 'SIDO'
      Origin = 'DB.B2BZIPCODE.SIDO'
      Size = 4
    end
    object qyZipGUGUN: TStringField
      DisplayLabel = #44396'/'#44400
      FieldName = 'GUGUN'
      Origin = 'DB.B2BZIPCODE.GUGUN'
      Size = 13
    end
    object qyZipDONG: TStringField
      DisplayLabel = #46041
      FieldName = 'DONG'
      Origin = 'DB.B2BZIPCODE.DONG'
      Size = 25
    end
    object qyZipRI: TStringField
      DisplayLabel = #47532
      FieldName = 'RI'
      Origin = 'DB.B2BZIPCODE.RI'
      Size = 36
    end
    object qyZipST_BUNJI: TStringField
      DisplayLabel = #49884#51089#48264#51648
      FieldName = 'ST_BUNJI'
      Origin = 'DB.B2BZIPCODE.ST_BUNJI'
      Size = 11
    end
    object qyZipED_BUNJI: TStringField
      DisplayLabel = #45149#48264#51648
      FieldName = 'ED_BUNJI'
      Origin = 'DB.B2BZIPCODE.ED_BUNJI'
      Size = 9
    end
  end
  object updZip: TUpdateSQL
    ModifySQL.Strings = (
      'update B2BZIPCODE'
      'set'
      '  NSEQ = :NSEQ,'
      '  ZIPCODE = :ZIPCODE,'
      '  SIDO = :SIDO,'
      '  GUGUN = :GUGUN,'
      '  DONG = :DONG,'
      '  RI = :RI,'
      '  ST_BUNJI = :ST_BUNJI,'
      '  ED_BUNJI = :ED_BUNJI'
      'where'
      '  NSEQ = :OLD_NSEQ')
    InsertSQL.Strings = (
      'insert into B2BZIPCODE'
      '  (NSEQ, ZIPCODE, SIDO, GUGUN, DONG, RI, ST_BUNJI, ED_BUNJI)'
      'values'
      
        '  (:NSEQ, :ZIPCODE, :SIDO, :GUGUN, :DONG, :RI, :ST_BUNJI, :ED_BU' +
        'NJI)')
    DeleteSQL.Strings = (
      'delete from B2BZIPCODE'
      'where'
      '  NSEQ = :OLD_NSEQ')
    Left = 272
    Top = 112
  end
  object qyTmp: TQuery
    DatabaseName = 'db'
    Left = 224
    Top = 200
  end
end
