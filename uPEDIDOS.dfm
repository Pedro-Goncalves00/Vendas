object Pedidos: TPedidos
  Left = 0
  Top = 0
  Caption = 'Pedidos'
  ClientHeight = 436
  ClientWidth = 705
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
    Width = 705
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 703
    object Edit1: TEdit
      Left = 24
      Top = 18
      Width = 305
      Height = 23
      TabOrder = 0
    end
    object BitBtn1: TBitBtn
      Left = 368
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Buscar'
      TabOrder = 1
    end
    object BitBtn2: TBitBtn
      Left = 624
      Top = 17
      Width = 75
      Height = 25
      Caption = 'Atualizar'
      TabOrder = 2
      OnClick = BitBtn2Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 376
    Width = 705
    Height = 60
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 368
    ExplicitWidth = 703
    object BitBtn3: TBitBtn
      Left = 1
      Top = 1
      Width = 75
      Height = 58
      Align = alLeft
      Caption = 'Novo'
      TabOrder = 0
      OnClick = BitBtn3Click
    end
    object BitBtn4: TBitBtn
      Left = 76
      Top = 1
      Width = 75
      Height = 58
      Align = alLeft
      Caption = 'Editar'
      TabOrder = 1
      OnClick = BitBtn4Click
    end
    object BitBtn5: TBitBtn
      Left = 629
      Top = 1
      Width = 75
      Height = 58
      Align = alRight
      Caption = 'Excluir'
      TabOrder = 2
      OnClick = BitBtn5Click
      ExplicitLeft = 627
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 57
    Width = 705
    Height = 319
    Align = alClient
    DataSource = DSPedidos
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
        FieldName = 'DATA'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CIDADE'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'UF'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TOTAL'
        Visible = True
      end>
  end
  object DSPedidos: TDataSource
    DataSet = DM.QryPedidos
    Left = 496
    Top = 232
  end
  object FDTable1: TFDTable
    Active = True
    IndexFieldNames = 'CODIGO'
    DetailFields = 'CODIGO'
    Connection = DM.FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'PEDIDOS'
    Left = 416
    Top = 240
    object FDTable1CODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
    end
    object FDTable1COD_CLI: TIntegerField
      FieldName = 'COD_CLI'
      Origin = 'COD_CLI'
      Required = True
    end
    object FDTable1DATA: TSQLTimeStampField
      FieldName = 'DATA'
      Origin = 'DATA'
      Required = True
    end
    object FDTable1TOTAL: TIntegerField
      FieldName = 'TOTAL'
      Origin = 'TOTAL'
    end
  end
end
