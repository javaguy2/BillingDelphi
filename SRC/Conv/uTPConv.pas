unit uTPConv;
{
거래처를 변환한다.
}
interface
uses Classes,DB,DBTables,SysUtils, Forms;

	procedure ConvTP2Billing(sPRJCODE,sKIND,sGetTPQuery : String);

implementation

uses DBConv, BillingUtil, ADODB;
{
1. 각 프로젝트 DB 별로 거래처를 임시 테이블에 넣는다.
  1.1 빌링에서 거래처의 주 키는 지로번호임으로 임시 테이블에 넣을때 지로번호로 키를 확인한다.
  1.2 기존 거래처인 경우는 회사 정보만 업데이트
  1.3 신규 거래처인 경우는 요금 정책까지 업데이트
2. 임시 거래처 테이블(B2BTP_TEMP)의 지로번호와 빌링 거래처의 지로번호로 조인하여 한방에 업데이트.

* 주의 사항
  -. 각 프로젝트별로 임시 테이블로 저장하기전 임시 거래처 테이블을 지우고 시작한다.
}

procedure ConvTP2Billing(sPRJCODE,sKIND,sGetTPQuery : String);
Var sSql,sISql,sTPCODE : String;
   nTPCODE:Integer;
   sGiroNO:String;
   vTmp :Array of Variant;
begin
  SetLength(vTmp,22);
  sTPCODE :='0000';

  //나중에 외부에서 받아야 하는 정보..
  {
  sGetTPQuery := 'SELECT '
	             + '       u.M_STPNUMBER , u.M_SCOMPANY , u.M_STPCODE, u.M_SADMUSERID , u.M_SCEO, u.M_SBUSCODE, u.M_SBUSTYPE, u.M_SKIND, '
               + '       u.M_SADDR, u.M_SADDR1, u.M_SADDR2, b.M_SPHONE, b.M_SFAX, b.M_SNAME, b.M_SEMAIL, b.M_SADDR M_SADDR_B, b.M_SZIPCODE, '
               + '       u.M_DREGTIME , b.M_SPART '
               + '  FROM TTP u, TBILLING b '
               + ' WHERE u.M_STPCODE = b.M_STPCODE '
               + '   AND u.m_sdefaultapp in (''DONGKUK'') and u.M_SACTIVE = ''AP'' and u.M_SDELETE = ''F'' '
               + '   AND b.M_BBILLING = ''T'' ';
  }
  with fmDbConv.qyOriDb do begin
  	Close;
    SQL.Text := sGetTPQuery;
    Open;
  end;
  fmDBConv.pbDown.Min := 0;
  fmDBConv.pbDown.Max := fmDbConv.qyOriDb.RecordCount;
    fmDbConv.qyOriDb.first;
    While (Not fmDbConv.qyOriDb.Eof) do begin
      sGiroNO := trim(fmDbConv.qyOriDb.FieldByName('GIRONO').AsString);
      //12자리 지로 번호가 아니면 변환하지 않는다.
      if ( Length(sGiroNo) = 12) then begin
        sSql := 'SELECT * FROM B2BTP WHERE PRJCODE=:PRJCODE AND GIRONO=:GIRONO';
        UOpenSQL(fmDBConv.qyTp, sSql,[sPRJCODE,sGiroNo]);
        if (fmDBConv.qyTp.RecordCount > 0) then begin
          sISQL := 'UPDATE';
          sTPCode := fmDBConv.qyTp.FieldByName('TPCODE').AsString;
        end else begin
          sISQL := 'INSERT';
          sSql := 'SELECT MAX(TPCODE) TPCODE FROM B2BTP WHERE PRJCODE=:PRJCODE ';
          UOpenSQL(fmDBConv.qyTmp, sSQl, [sPRJCODE]);
          if (fmDBConv.qyTmp.FieldByName('TPCODE').AsString='') then
            nTpCode := 1
          else
            nTpCode := fmDBConv.qyTmp.FieldByName('TPCODE').AsInteger+1;
          //
          sTPCode := Copy(sTPCode, 1,5-Length(IntToStr(nTpCode))) + IntToStr(nTpCode);
        end;

        vTmp[00] := sPRJCODE;
        vTmp[01] := sTPCODE;
        vTmp[02] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SCOMPANY').AsString),1,60); //회사명
        vTmp[03] := fmDbConv.qyOriDb.FieldByName('M_SBUSCODE').AsString;//사업자번호
        vTmp[04] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SCEO').AsString),1,40);  //대표자명
        vTmp[05] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SPHONE').AsString),1,20);  //전화번호

        vTmp[06] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SFAX').AsString),1,20);//팩스번호
        vTmp[07] := COPY(Trim(fmDbConv.qyOriDb.FieldByName('M_SADDR').AsString
                                +fmDbConv.qyOriDb.FieldByName('M_SADDR1').AsString
                                +fmDbConv.qyOriDb.FieldByName('M_SADDR2').AsString),1,100);//회사주소
        vTmp[08] := cOPY(Trim(fmDbConv.qyOriDb.FieldByName('M_SPART').AsString),1,20);//부서
        vTmp[09] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SNAME').AsString),1,40);//이용자
        vTmp[10] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SADMUSERID').AsString),1,10);//사용ID
        vTmp[11] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SEMAIL').AsString),1,60);//EMail
        vTmp[12] := '';//우편번호
        vTmp[13] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SZIPCODE').AsString),1,6);//청구지우편번호
        vTmp[14] := Copy(fmDbConv.qyOriDb.FieldByName('M_SADDR_B').AsString,1,100);//요금청구주소

        vTmp[15] := Copy(sGiroNo,1,12);
        vTmp[16] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SBUSTYPE').AsString),1,60);     //업태
        vTmp[17] := Copy(Trim(fmDbConv.qyOriDb.FieldByName('M_SKIND').AsString),1,60);     //종목
        vTmp[18] := sKIND;
        vTmp[19] := Trim(fmDbConv.qyOriDb.FieldByName('M_STPCODE').AsString);    //MailboxID
        if (sISQL='INSERT') then begin
          //신규업체일때만 기본요금과 유지보수료 프로젝트 디폴트 값 적용
          sSql := 'SELECT  DEF_AMOUNT, AS_AMOUNT FROM B2BPRJ WHERE PRJCODE=:PRJCODE ';
          UOpenSQL(fmDBConv.qyTmp, sSQl, [sPRJCODE]);
          vTmp[20] := fmDBConv.qyTmp.FieldByName('DEF_AMOUNT').AsFLOAT; //기본요금
          vTmp[21] := fmDBConv.qyTmp.FieldByName('AS_AMOUNT').AsFLOAT;     //유지보수료

          sSql := 'INSERT INTO B2BTP (PRJCODE, TPCODE, TPNAME, REG_NO, BOSS_NAME, TEL_NO, FAX_NO,'
                + ' ADDRESS, USER_PART, USER_NAME, USER_ID, USER_EMAIL, ZIPCODE, RECV_ZIPCODE, RECV_ADDRESS,'
                + ' GIRONO, UPTAE, JONGMOK, AMOUNT_KIND, MAILBOXID, DEF_AMOUNT, AS_AMOUNT ) '
                + ' VALUES (:PRJCODE, :TPCODE, :TPNAME, :REG_NO, :BOSS_NAME, :TEL_NO, :FAX_NO, :ADDRESS,'
                + ' :USER_PART, :USER_NAME, :USER_ID, :USER_EMAIL, :ZIPCODE, :RECV_ZIPCODE, :RECV_ADDRESS,'
                + ' :GIRONO, :UPTAE, :JONGMOK, :AMOUNT_KIND, :MAILBOXID,:DEF_AMOUNT, :AS_AMOUNT )';
                          //B2BPRJ_AMOUNT (요금정책) 카피하기
          UExecSQL(fmDBConv.qyTmp, sSql, vTmp);
          sSql := 'INSERT INTO B2BTP_AMOUNT  '
                + ' SELECT PRJCODE, :TPCODE TPCODE, SERIALNO, NQTY, APP_AMOUNT FROM B2BPRJ_AMOUNT '
                + ' WHERE PRJCODE =:PRJCODE ';
          UExecSQL(fmDBConv.qyTmp, sSql, [vTmp[1],vTmp[0]]);
        end else begin      //UPDATE
          sSql := 'UPDATE B2BTP SET'
                + ' PRJCODE=:P0, TPCODE=:P1, TPNAME=:P2, REG_NO=:P3, BOSS_NAME=:P4, TEL_NO=:P5, FAX_NO=:P6,'
                + ' ADDRESS=:P7, USER_PART=:P8, USER_NAME=:P9, USER_ID=:10, USER_EMAIL=:P11, ZIPCODE=:P12,'
                + ' RECV_ZIPCODE=:P13, RECV_ADDRESS=:P14, GIRONO=:P17,'  //AS_AMOUNT,DEF_AMOUNT는 수정일때 반영 암함.
                + ' UPTAE=:P18, JONGMOK=:P19, MAILBOXID=:P21'      //요금정책 반영 안함.. AMOUNT_KIND=:P20 제거 =>vTMP[18]매핑 20060405
                + ' WHERE PRJCODE=:PRJCODE AND TPCODE=:TPCODE ';
          UExecSQL(fmDBConv.qyTmp, sSql, [vTmp[0],vTmp[1],vTmp[2],vTmp[3],vTmp[4],vTmp[5],vTmp[6],vTmp[7],vTmp[8],vTmp[9],vTmp[10],
                 vTmp[11],vTmp[12],vTmp[13],vTmp[14],vTmp[15],vTmp[16],vTmp[17],vTmp[19],
                  vTmp[0],vTmp[1]]);
        end;
      end;
      fmDbConv.qyOriDb.Next;
      fmDBConv.pbDown.StepBy(1);
      Application.ProcessMessages;
  end;
end;
end.
