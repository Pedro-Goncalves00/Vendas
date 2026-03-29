object Form4: TForm4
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
  Position = poDesktopCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 45
    Height = 15
    Caption = 'CODIGO'
    FocusControl = DBEdit1
  end
  object Label2: TLabel
    Left = 64
    Top = 16
    Width = 35
    Height = 15
    Caption = 'NOME'
    FocusControl = DBEdit2
  end
  object Label3: TLabel
    Left = 8
    Top = 64
    Width = 53
    Height = 15
    Caption = 'CNPJ_CPF'
    FocusControl = edtCPFCNPJ
  end
  object Label4: TLabel
    Left = 8
    Top = 112
    Width = 34
    Height = 15
    Caption = 'EMAIL'
    FocusControl = DBEdit4
  end
  object Label5: TLabel
    Left = 8
    Top = 160
    Width = 41
    Height = 15
    Caption = 'CIDADE'
    FocusControl = DBEdit5
  end
  object Label6: TLabel
    Left = 8
    Top = 216
    Width = 14
    Height = 15
    Caption = 'UF'
    FocusControl = DBEdit6
  end
  object Panel1: TPanel
    Left = 0
    Top = 328
    Width = 331
    Height = 41
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 320
    ExplicitWidth = 329
    object BitBtn1: TBitBtn
      Left = 1
      Top = 1
      Width = 75
      Height = 39
      Align = alLeft
      Caption = 'Salvar'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 255
      Top = 1
      Width = 75
      Height = 39
      Align = alRight
      Caption = 'Cancelar'
      ModalResult = 3
      TabOrder = 1
      OnClick = BitBtn2Click
      ExplicitLeft = 253
    end
  end
  object DBEdit1: TDBEdit
    Left = 8
    Top = 32
    Width = 45
    Height = 23
    Color = clBtnFace
    DataField = 'CODIGO'
    DataSource = DataSource1
    ReadOnly = True
    TabOrder = 1
  end
  object DBEdit2: TDBEdit
    Left = 64
    Top = 32
    Width = 209
    Height = 23
    DataField = 'NOME'
    DataSource = DataSource1
    TabOrder = 2
    OnExit = DBEdit2Exit
  end
  object edtCPFCNPJ: TDBEdit
    Left = 8
    Top = 83
    Width = 299
    Height = 23
    DataField = 'CNPJ_CPF'
    DataSource = DataSource1
    TabOrder = 3
    OnEnter = edtCPFCNPJEnter
    OnExit = edtCPFCNPJExit
  end
  object DBEdit4: TDBEdit
    Left = 8
    Top = 128
    Width = 304
    Height = 23
    DataField = 'EMAIL'
    DataSource = DataSource1
    TabOrder = 4
  end
  object DBEdit5: TDBEdit
    Left = 8
    Top = 176
    Width = 304
    Height = 23
    DataField = 'CIDADE'
    DataSource = DataSource1
    TabOrder = 5
  end
  object DBEdit6: TDBEdit
    Left = 8
    Top = 232
    Width = 34
    Height = 23
    DataField = 'UF'
    DataSource = DataSource1
    TabOrder = 6
  end
  object DataSource1: TDataSource
    DataSet = DM.QryClientes
    Left = 216
    Top = 232
  end
end
