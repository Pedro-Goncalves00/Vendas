object viewProdutos: TviewProdutos
  Left = 0
  Top = 0
  Caption = 'PRODUTOS'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 49
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 622
    object editBuscaProdutos: TEdit
      Left = 16
      Top = 18
      Width = 273
      Height = 23
      TabOrder = 0
    end
    object btnBuscaProdutos: TBitBtn
      Left = 312
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Pesquisar'
      TabOrder = 1
      OnClick = btnBuscaProdutosClick
    end
    object btnAtualizar: TBitBtn
      Left = 533
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Atualizar'
      TabOrder = 2
      OnClick = btnAtualizarClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 400
    Width = 624
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 392
    ExplicitWidth = 622
    object btnCadastrar: TBitBtn
      Left = 1
      Top = 1
      Width = 75
      Height = 39
      Align = alLeft
      Caption = 'Cadastrar'
      ModalResult = 2
      TabOrder = 0
      OnClick = btnCadastrarClick
    end
    object btnEditar: TBitBtn
      Left = 76
      Top = 1
      Width = 75
      Height = 39
      Align = alLeft
      Caption = 'Editar'
      TabOrder = 1
      OnClick = btnEditarClick
    end
    object btnExcluir: TBitBtn
      Left = 548
      Top = 1
      Width = 75
      Height = 39
      Align = alRight
      Caption = 'Excluir'
      TabOrder = 2
      OnClick = btnExcluirClick
      ExplicitLeft = 546
    end
  end
  object grdProdutos: TDBGrid
    Left = 0
    Top = 49
    Width = 624
    Height = 351
    Align = alClient
    DataSource = DSProdutos
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CODIGO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DESCRICAO'
        Width = 500
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRECO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTOQUE'
        Visible = True
      end>
  end
  object DSProdutos: TDataSource
    Left = 424
    Top = 216
  end
end
