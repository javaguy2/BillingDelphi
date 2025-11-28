unit uDBConf;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,IniFiles;

type
  TfmDBConf = class(TForm)
  private
    { Private declarations }
    //특정섹션 내에 해당키값의 문자열 가져오기
     function Read2Data(section,key:String):String;
  public
    { Public declarations }
  end;

var
  fmDBConf: TfmDBConf;

implementation

{$R *.dfm}
//특정섹션 내에 해당키값의 문자열 가져오기
function TfmDBConf.Read2Data(section,key:String):String;
var ini : TIniFile;
begin
  ini := TIniFile.create(ExtractFilePath(Application.ExeName)+'DBConf.ini');
  try
		result := ini.ReadString(section, key,'');
  finally
  	ini.Free;
  end;
end;

end.

