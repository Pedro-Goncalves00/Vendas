object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Principal'
  ClientHeight = 460
  ClientWidth = 634
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 634
    Height = 73
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 632
    object BitBtn1: TBitBtn
      Left = 0
      Top = 0
      Width = 73
      Height = 73
      Align = alLeft
      Caption = 'CLIENTES'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 73
      Top = 0
      Width = 75
      Height = 73
      Align = alLeft
      Caption = 'PRODUTOS'
      TabOrder = 1
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 148
      Top = 0
      Width = 75
      Height = 73
      Align = alLeft
      Caption = 'PEDIDOS'
      TabOrder = 2
      OnClick = BitBtn3Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 73
    Width = 634
    Height = 387
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 632
    ExplicitHeight = 379
  end
end
