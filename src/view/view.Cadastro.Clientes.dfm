object viewCadastroClientes: TviewCadastroClientes
  Left = 0
  Top = 0
  Caption = 'Cadastro Cliente'
  ClientHeight = 369
  ClientWidth = 331
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 45
    Height = 15
    Caption = 'CODIGO'
    FocusControl = edtCodigo
  end
  object Label2: TLabel
    Left = 64
    Top = 16
    Width = 35
    Height = 15
    Caption = 'NOME'
  end
  object Label3: TLabel
    Left = 8
    Top = 64
    Width = 53
    Height = 15
    Caption = 'CNPJ_CPF'
  end
  object Label4: TLabel
    Left = 8
    Top = 112
    Width = 34
    Height = 15
    Caption = 'EMAIL'
  end
  object Label5: TLabel
    Left = 8
    Top = 160
    Width = 41
    Height = 15
    Caption = 'CIDADE'
  end
  object Label6: TLabel
    Left = 8
    Top = 216
    Width = 14
    Height = 15
    Caption = 'UF'
  end
  object Panel1: TPanel
    Left = 0
    Top = 328
    Width = 331
    Height = 41
    Align = alBottom
    TabOrder = 0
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
      Left = 255
      Top = 1
      Width = 75
      Height = 39
      Align = alRight
      Caption = 'Cancelar'
      ModalResult = 3
      TabOrder = 1
      OnClick = btnCancelarClick
    end
  end
  object edtCodigo: TDBEdit
    Left = 8
    Top = 35
    Width = 45
    Height = 23
    Color = clBtnFace
    DataField = 'CODIGO'
    ReadOnly = True
    TabOrder = 1
  end
  object edtNome: TEdit
    Left = 59
    Top = 35
    Width = 214
    Height = 23
    TabOrder = 2
    Text = 'edtNome'
  end
  object edtCPFCNPJ: TEdit
    Left = 8
    Top = 85
    Width = 265
    Height = 23
    TabOrder = 3
    Text = 'edtCPFCNPJ'
  end
  object edtEmail: TEdit
    Left = 8
    Top = 131
    Width = 265
    Height = 23
    TabOrder = 4
    Text = 'edtEmail'
  end
  object edtCidade: TEdit
    Left = 8
    Top = 179
    Width = 265
    Height = 23
    TabOrder = 5
    Text = 'edtCidade'
  end
  object edtUF: TEdit
    Left = 8
    Top = 237
    Width = 34
    Height = 23
    TabOrder = 6
    Text = 'edtUF'
  end
end
