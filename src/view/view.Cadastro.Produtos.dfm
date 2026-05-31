object viewCadastroProdutos: TviewCadastroProdutos
  Left = 0
  Top = 0
  Caption = 'Cadastro Produtos'
  ClientHeight = 218
  ClientWidth = 518
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 45
    Height = 15
    Caption = 'CODIGO'
    FocusControl = DBEdit1
  end
  object Label2: TLabel
    Left = 59
    Top = 8
    Width = 63
    Height = 15
    Caption = 'DESCRICAO'
    FocusControl = DBEdit2
  end
  object Label3: TLabel
    Left = 8
    Top = 64
    Width = 37
    Height = 15
    Caption = 'PRECO'
    FocusControl = DBEdit3
  end
  object Label4: TLabel
    Left = 192
    Top = 64
    Width = 50
    Height = 15
    Caption = 'ESTOQUE'
    FocusControl = DBEdit4
  end
  object DBEdit1: TDBEdit
    Left = 8
    Top = 24
    Width = 45
    Height = 23
    Color = clBtnFace
    DataField = 'CODIGO'
    DataSource = dsCadastroProdutos
    ReadOnly = True
    TabOrder = 3
  end
  object DBEdit2: TDBEdit
    Left = 59
    Top = 24
    Width = 450
    Height = 23
    DataField = 'DESCRICAO'
    DataSource = dsCadastroProdutos
    TabOrder = 0
  end
  object DBEdit3: TDBEdit
    Left = 8
    Top = 85
    Width = 154
    Height = 23
    DataField = 'PRECO'
    DataSource = dsCadastroProdutos
    TabOrder = 1
  end
  object DBEdit4: TDBEdit
    Left = 192
    Top = 85
    Width = 154
    Height = 23
    DataField = 'ESTOQUE'
    DataSource = dsCadastroProdutos
    TabOrder = 2
  end
  object Panel1: TPanel
    Left = 0
    Top = 177
    Width = 518
    Height = 41
    Align = alBottom
    TabOrder = 4
    object btnSalvar: TBitBtn
      Left = 1
      Top = 1
      Width = 75
      Height = 39
      Align = alLeft
      Caption = 'Salvar'
      TabOrder = 0
      OnClick = btnSalvarClick
    end
    object btnCancelar: TBitBtn
      Left = 442
      Top = 1
      Width = 75
      Height = 39
      Align = alRight
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object dsCadastroProdutos: TDataSource
    Left = 408
    Top = 104
  end
end
