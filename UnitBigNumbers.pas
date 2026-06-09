unit UnitBigNumbers;

interface

uses
  SysUtils, Classes;

type
  TBigNumbersSum = class
  private
    FNumber1: string;
    FNumber2: string;
    FResult: string;
  public
    procedure ReadFromFile(const AFileName: string);
    procedure AddNumbers;
    procedure WriteToFile(const AFileName: string);

    property Number1: string read FNumber1;
    property Number2: string read FNumber2;
    property Result: string read FResult;
  end;

implementation

{ TBigNumbersSum }

procedure TBigNumbersSum.AddNumbers;
var
  i, j: Integer;
  Len1, Len2: Integer;
  Carry: Integer;
  Digit1, Digit2, Sum: Integer;
begin
  Len1 := Length(FNumber1);
  Len2 := Length(FNumber2);
  Carry := 0;
  FResult := '';
  
  i := Len1;
  j := Len2;
  
  while (i > 0) or (j > 0) or (Carry > 0) do
  begin
    if i > 0 then
      Digit1 := Ord(FNumber1[i]) - Ord('0')
    else
      Digit1 := 0;
      
    if j > 0 then
      Digit2 := Ord(FNumber2[j]) - Ord('0')
    else
      Digit2 := 0;
    
    Sum := Digit1 + Digit2 + Carry;
    Carry := Sum div 10;
    FResult := Chr((Sum mod 10) + Ord('0')) + FResult;
    
    Dec(i);
    Dec(j);
  end;
end;

procedure TBigNumbersSum.ReadFromFile(const AFileName: string);
resourcestring
  sErrFileNotFound = 'Файл не найден: %s';
  sErrCountLines = 'Файл должен содержать как минимум две строки с числами';
  sErrFirstNumEmpt = 'Первое число пустое';
  sErrSecondNumEmpt = 'Второе число пустое';
  sErrFirstNumIncorrect = 'Первое число содержит недопустимые символы';
  sErrSecondNumIncorrect = 'Второе число содержит недопустимые символы';
var
  FileLines: TStringList;
  i:Integer;
begin
  FileLines := TStringList.Create;
  try
    if not FileExists(AFileName) then
      raise Exception.Create(Format(sErrFileNotFound, [AFileName]));

    FileLines.LoadFromFile(AFileName);
    
    if FileLines.Count < 2 then
      raise Exception.Create(sErrCountLines);
    
    FNumber1 := Trim(FileLines[0]);
    FNumber2 := Trim(FileLines[1]);

    if FNumber1 = '' then
      raise Exception.Create(sErrFirstNumEmpt);
    if FNumber2 = '' then
      raise Exception.Create(sErrSecondNumEmpt);
      
    for i := 1 to Length(FNumber1) do
      if not (FNumber1[i] in ['0'..'9']) then
        raise Exception.Create(sErrFirstNumIncorrect);

    for i := 1 to Length(FNumber2) do
      if not (FNumber2[i] in ['0'..'9']) then
        raise Exception.Create(sErrSecondNumIncorrect);
  finally
    FileLines.Free;
  end;
end;

procedure TBigNumbersSum.WriteToFile(const AFileName: string);
var
  FileLines: TStringList;
begin
  FileLines := TStringList.Create;
  try
    FileLines.Add(FNumber1);
    FileLines.Add(FNumber2);
    FileLines.Add(FResult);
    FileLines.SaveToFile(AFileName);
  finally
    FileLines.Free;
  end;
end;

end.
