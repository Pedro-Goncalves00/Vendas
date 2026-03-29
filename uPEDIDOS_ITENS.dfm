object Pedidos_itens: TPedidos_itens
  Left = 0
  Top = 0
  Caption = 'Pedidos Itens'
  ClientHeight = 394
  ClientWidth = 606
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
    Top = 50
    Width = 45
    Height = 15
    Caption = 'CODIGO'
    FocusControl = DBEdit1
  end
  object Label2: TLabel
    Left = 72
    Top = 50
    Width = 35
    Height = 15
    Caption = 'NOME'
    FocusControl = DBEdit2
  end
  object Label3: TLabel
    Left = 279
    Top = 50
    Width = 41
    Height = 15
    Caption = 'CIDADE'
    FocusControl = DBEdit3
  end
  object Label4: TLabel
    Left = 496
    Top = 50
    Width = 14
    Height = 15
    Caption = 'UF'
    FocusControl = DBEdit4
  end
  object Label5: TLabel
    Left = 368
    Top = 231
    Width = 34
    Height = 15
    Caption = 'TOTAL'
    FocusControl = DBEdit5
  end
  object Label6: TLabel
    Left = 8
    Top = 3
    Width = 29
    Height = 15
    Caption = 'DATA'
    FocusControl = edtData
  end
  object DBGrid2: TDBGrid
    Left = 8
    Top = 105
    Width = 500
    Height = 120
    DataSource = DSItens
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'COD_PED'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CODIGO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COD_PROD'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'QTDE'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRECO_UNIT'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SUBTOTAL'
        Visible = True
      end>
  end
  object DBEdit1: TDBEdit
    Left = 8
    Top = 66
    Width = 42
    Height = 23
    DataField = 'COD_CLI'
    DataSource = Pedidos.DSPedidos
    TabOrder = 1
  end
  object DBEdit2: TDBEdit
    Left = 72
    Top = 66
    Width = 199
    Height = 23
    TabOrder = 2
  end
  object DBEdit3: TDBEdit
    Left = 279
    Top = 66
    Width = 198
    Height = 23
    TabOrder = 3
  end
  object DBEdit4: TDBEdit
    Left = 496
    Top = 66
    Width = 34
    Height = 23
    TabOrder = 4
  end
  object DBEdit5: TDBEdit
    Left = 368
    Top = 247
    Width = 81
    Height = 23
    DataSource = Pedidos.DSPedidos
    TabOrder = 5
  end
  object edtData: TDBEdit
    Left = 8
    Top = 21
    Width = 94
    Height = 23
    DataField = 'DATA'
    DataSource = DataSource1
    MaxLength = 10
    TabOrder = 6
  end
  object Panel1: TPanel
    Left = 0
    Top = 344
    Width = 606
    Height = 50
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 7
    ExplicitTop = 336
    ExplicitWidth = 604
    object BitBtn1: TBitBtn
      Left = 0
      Top = 0
      Width = 75
      Height = 50
      Align = alLeft
      Caption = 'Salvar'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 531
      Top = 0
      Width = 75
      Height = 50
      Align = alRight
      Caption = 'Cancelar'
      TabOrder = 1
      OnClick = BitBtn2Click
      ExplicitLeft = 529
    end
    object BitBtn3: TBitBtn
      Left = 456
      Top = 0
      Width = 75
      Height = 50
      Align = alRight
      Caption = 'Excluir'
      TabOrder = 2
      OnClick = BitBtn3Click
      ExplicitLeft = 454
    end
  end
  object DBNavigator1: TDBNavigator
    Left = 48
    Top = 288
    Width = 240
    Height = 25
    DataSource = DSItens
    TabOrder = 8
  end
  object DataSource1: TDataSource
    DataSet = DM.tblPedidos
    Left = 512
    Top = 127
  end
  object DSItens: TDataSource
    DataSet = FDTable1
    Left = 120
    Top = 223
  end
  object FDTable1: TFDTable
    Active = True
    IndexFieldNames = 'COD_PED'
    MasterSource = Pedidos.DSPedidos
    MasterFields = 'CODIGO;COD_CLI'
    Connection = DM.FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    UpdateOptions.KeyFields = 'CODIGO'
    TableName = 'PEDIDOS_ITENS'
    Left = 64
    Top = 232
    object FDTable1COD_PED: TIntegerField
      FieldName = 'COD_PED'
      Origin = 'COD_PED'
      Required = True
    end
    object FDTable1CODIGO: TIntegerField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      Required = True
    end
    object FDTable1COD_PROD: TIntegerField
      FieldName = 'COD_PROD'
      Origin = 'COD_PROD'
      Required = True
    end
    object FDTable1QTDE: TIntegerField
      FieldName = 'QTDE'
      Origin = 'QTDE'
      Required = True
    end
    object FDTable1PRECO_UNIT: TSingleField
      FieldName = 'PRECO_UNIT'
      Origin = 'PRECO_UNIT'
      Required = True
    end
    object FDTable1SUBTOTAL: TIntegerField
      FieldName = 'SUBTOTAL'
      Origin = 'SUBTOTAL'
    end
  end
  object FDTable2: TFDTable
    Active = True
    IndexFieldNames = 'CODIGO;COD_CLI'
    MasterSource = DSItens
    MasterFields = 'COD_PED'
    Connection = DM.FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'PEDIDOS'
    Left = 504
    Top = 192
    object FDTable2CODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
    end
    object FDTable2COD_CLI: TIntegerField
      FieldName = 'COD_CLI'
      Origin = 'COD_CLI'
      Required = True
    end
    object FDTable2DATA: TSQLTimeStampField
      FieldName = 'DATA'
      Origin = 'DATA'
      Required = True
      EditMask = '!99/99/0000;1;_'
    end
    object FDTable2TOTAL: TIntegerField
      FieldName = 'TOTAL'
      Origin = 'TOTAL'
      DisplayFormat = ',0.00'
    end
  end
end
