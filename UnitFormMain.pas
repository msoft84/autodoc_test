unit UnitFormMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TFormMain = class(TForm)
    MemoLog: TMemo;
    ButtonTest: TButton;
    OpenDialog: TOpenDialog;
    procedure ButtonTestClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMain: TFormMain;

implementation

uses UnitBigNumbers;

{$R *.dfm}

procedure TFormMain.ButtonTestClick(Sender: TObject);
resourcestring
  sErrLine = 'Ошибка: %s';
  sMsgComplete = 'Сложение завершено, результат сохранен: %s';
begin
  if not OpenDialog.Execute then
    Exit;
  with TBigNumbersSum.Create do
  try
    try
      ReadFromFile(OpenDialog.FileName);
      AddNumbers;
      WriteToFile(OpenDialog.FileName);
      MemoLog.Lines.Add(Format(sMsgComplete, [OpenDialog.FileName]));
    except
      on E: Exception do
        MemoLog.Lines.Add(Format(sErrLine, [E.Message]));
    end;
  finally
    Free;
  end;
end;

end.
