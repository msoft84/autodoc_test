object FormMain: TFormMain
  Left = 591
  Top = 346
  Width = 707
  Height = 454
  Caption = #1057#1083#1086#1078#1077#1085#1080#1077' '#1086#1095#1077#1085#1100' '#1073#1086#1083#1100#1096#1080#1093' '#1095#1080#1089#1077#1083
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object MemoLog: TMemo
    Left = 16
    Top = 48
    Width = 657
    Height = 353
    TabOrder = 0
  end
  object ButtonTest: TButton
    Left = 16
    Top = 8
    Width = 145
    Height = 25
    Caption = #1057#1083#1086#1078#1080#1090#1100' '#1095#1080#1089#1083#1072' '#1080#1079' '#1092#1072#1081#1083#1072
    TabOrder = 1
    OnClick = ButtonTestClick
  end
  object OpenDialog: TOpenDialog
    FileName = 'C:\Works\autodoc\bin\624247b6-2037-4ed7-be34-0099db6baf43.txt'
    Filter = #1058#1077#1082#1089#1090#1086#1074#1099#1077' '#1092#1072#1081#1083#1099' (*.txt)|*.txt'
    Left = 216
    Top = 16
  end
end
