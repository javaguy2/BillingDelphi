program B2BBilling;

{%File '요구사항.TXT'}

uses
  Forms,
  MAIN in 'MAIN.PAS' {fmMain},
  about in 'about.pas' {AboutBox},
  List2 in 'List\List2.pas' {fmList2},
  input in 'List\INPUT.PAS' {fmInput},
  TpList in 'Code\TpList.pas' {fmTpList},
  TpIN in 'Code\TpIN.pas' {fmTpIn},
  PrjIN in 'Code\PrjIN.pas' {fmPrjIn},
  ZipList in 'Code\ZipList.pas' {fmZipList},
  ZipIn in 'Code\ZipIn.pas' {fmZipIn},
  taxlist in 'Tax\taxlist.pas' {fmTax},
  List in 'List\List.pas' {fmList},
  TaxIn in 'Tax\TaxIn.pas' {fmTaxIn},
  BillingUtil in 'BillingUtil.pas',
  TaxDetIn in 'Tax\TaxDetIn.pas' {fmTaxDetIn},
  TpAIN in 'Code\TpAIN.pas' {fmTpAIn},
  prtorder in 'order\prtorder.pas' {fmPrtOrder},
  OrderIn in 'order\OrderIn.pas' {fmOrderIn},
  OrderDetIn in 'order\OrderDetIn.pas' {fmOrdDetIn},
  order in 'order\ORDER.PAS' {fmOrder},
  prtGiro in 'order\prtGiro.pas' {fmPrtGiro},
  prtLabel in 'order\prtLabel.pas' {fmPrtLabel},
  TaxDivi in 'Tax\TaxDivi.pas' {fmTaxDivi},
  prtRep01 in 'Etc\prtRep01.pas' {fmRep01},
  prjList in 'Code\prjList.pas' {fmPrjList},
  PrjAIN in 'Code\PrjAIN.pas' {fmPrjAIN},
  AppUser in 'User\AppUser.pas' {fmUser},
  UserIN in 'User\UserIN.pas' {fmUserIn},
  prtMisu in 'Etc\prtMisu.pas' {fmPrtMisu},
  prtTax in 'Tax\prtTax.pas' {fmPrtTax},
  prtTaxNew in 'Tax\prtTaxNew.pas' {fmPrtTaxNew},
  uTPConv in 'Conv\uTPConv.pas',
  Conv2 in 'Conv\Conv2.pas' {fmConv},
  DBConv in 'Conv\DBConv.pas' {fmDBConv},
  uDBConf in 'Conf\uDBConf.pas' {fmDBConf},
  uAmountConv in 'Conv\uAmountConv.pas',
  saveExcelTemplate in 'Excel\saveExcelTemplate.pas',
  docList in 'Code\docList.pas' {fmDocList},
  docKindIn in 'Code\docKindIn.pas' {fmDocKindIn},
  docListIn in 'Code\docListIn.pas' {fmDocListIn},
  ConvertSourcData in 'Conv\ConvertSourcData.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfmMain, fmMain);
  Application.Run;
end.
