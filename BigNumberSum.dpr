program BigNumberSum;

uses
  Forms,
  UnitFormMain in 'UnitFormMain.pas' {FormMain},
  UnitBigNumbers in 'UnitBigNumbers.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
