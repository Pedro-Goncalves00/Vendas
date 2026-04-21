object viewPrincipal: TviewPrincipal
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
  Position = poMainFormCenter
  Visible = True
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 634
    Height = 73
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object btnClientes: TBitBtn
      Left = 0
      Top = 0
      Width = 73
      Height = 73
      Align = alLeft
      Caption = 'CLIENTES'
      TabOrder = 0
      OnClick = btnClientesClick
    end
    object btnProdutos: TBitBtn
      Left = 73
      Top = 0
      Width = 75
      Height = 73
      Align = alLeft
      Caption = 'PRODUTOS'
      TabOrder = 1
      OnClick = btnProdutosClick
    end
    object btnPedidos: TBitBtn
      Left = 148
      Top = 0
      Width = 75
      Height = 73
      Align = alLeft
      Caption = 'PEDIDOS'
      TabOrder = 2
      OnClick = btnPedidosClick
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
  end
end
