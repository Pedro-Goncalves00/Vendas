object DM: TDM
  Height = 395
  Width = 475
  PixelsPerInch = 120
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=C:\Estudo\Vendas\VENDAS.FDB'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Protocol=TCPIP'
      'Server=LOCALHOST'
      'Port=3050'
      'SQLDialect=1'
      'DriverID=FB')
    Connected = True
    LoginPrompt = False
    Left = 48
    Top = 24
  end
  object QryClientes: TFDQuery
    Active = True
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT'
      '  CODIGO, '
      '  NOME, '
      '  CNPJ_CPF, '
      '  EMAIL, '
      '  CIDADE, '
      '  UF'
      ' FROM CLIENTES')
    Left = 154
    Top = 35
    object QryClientesCODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      ReadOnly = True
    end
    object QryClientesNOME: TWideStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Required = True
    end
    object QryClientesCNPJ_CPF: TWideStringField
      FieldName = 'CNPJ_CPF'
      KeyFields = 'CNPJ_CPF'
      Origin = 'CNPJ_CPF'
      Size = 14
    end
    object QryClientesEMAIL: TWideStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
    end
    object QryClientesCIDADE: TWideStringField
      FieldName = 'CIDADE'
      Origin = 'CIDADE'
      Size = 30
    end
    object QryClientesUF: TWideStringField
      FieldName = 'UF'
      Origin = 'UF'
      Size = 2
    end
  end
  object tbPRODUTOS: TFDTable
    Active = True
    IndexFieldNames = 'CODIGO'
    Connection = FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'PRODUTOS'
    Left = 232
    Top = 288
    object tbPRODUTOSCODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      ReadOnly = True
    end
    object tbPRODUTOSDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Required = True
      Size = 250
    end
    object tbPRODUTOSPRECO: TSingleField
      FieldName = 'PRECO'
      Origin = 'PRECO'
      Required = True
      EditFormat = '0.00'
    end
    object tbPRODUTOSESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
      Origin = 'ESTOQUE'
      Required = True
    end
  end
  object tblPedidos: TFDTable
    Active = True
    IndexFieldNames = 'CODIGO'
    DetailFields = 'CODIGO;COD_CLI'
    Connection = FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    UpdateOptions.KeyFields = 'CODIGO'
    TableName = 'PEDIDOS'
    Left = 40
    Top = 128
    object tblPedidosDATA: TSQLTimeStampField
      FieldName = 'DATA'
      Origin = 'DATA'
      Required = True
      EditMask = '!99/99/0000;1;_'
    end
    object tblPedidosCODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ReadOnly = True
    end
    object tblPedidosCOD_CLI: TIntegerField
      FieldName = 'COD_CLI'
      Origin = 'COD_CLI'
      Required = True
    end
    object tblPedidosNOME_CLIENTE: TStringField
      FieldKind = fkLookup
      FieldName = 'NOME_CLIENTE'
      LookupDataSet = QryClientes
      LookupKeyFields = 'NOME'
      LookupResultField = 'NOME'
      KeyFields = 'COD_CLI'
      Lookup = True
    end
    object tblPedidosTOTAL: TIntegerField
      FieldName = 'TOTAL'
      Origin = 'TOTAL'
    end
  end
  object tblPedidosItens: TFDTable
    Active = True
    IndexFieldNames = 'COD_PED'
    DetailFields = 'COD_PED'
    Connection = FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'PEDIDOS_ITENS'
    Left = 200
    Top = 144
    object tblPedidosItensCOD_PED: TIntegerField
      FieldName = 'COD_PED'
      Origin = 'COD_PED'
    end
    object tblPedidosItensCODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ReadOnly = True
    end
    object tblPedidosItensCOD_PROD: TIntegerField
      FieldName = 'COD_PROD'
      Origin = 'COD_PROD'
    end
    object tblPedidosItensQTDE: TIntegerField
      FieldName = 'QTDE'
      Origin = 'QTDE'
      Required = True
    end
    object tblPedidosItensPRECO_UNIT: TSingleField
      FieldName = 'PRECO_UNIT'
      LookupDataSet = QryPedidos
      Origin = 'PRECO_UNIT'
      Required = True
    end
    object tblPedidosItensSUBTOTAL: TIntegerField
      FieldName = 'SUBTOTAL'
      Origin = 'SUBTOTAL'
    end
    object tblPedidosItensNOME: TStringField
      FieldKind = fkLookup
      FieldName = 'NOME'
      LookupDataSet = tblPedidos
      LookupKeyFields = 'COD_CLI'
      LookupResultField = 'COD_CLI'
      KeyFields = 'COD_PED'
      Lookup = True
    end
  end
  object QryPedidos: TFDQuery
    Active = True
    IndexFieldNames = 'COD_CLI'
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT'
      'PEDIDOS.CODIGO,'
      'PEDIDOS.DATA,'
      'PEDIDOS.COD_CLI,'
      'CLIENTES.NOME,'
      'CLIENTES.CIDADE,'
      'CLIENTES.UF,'
      'PEDIDOS.TOTAL'
      'FROM PEDIDOS'
      'INNER JOIN CLIENTES ON PEDIDOS.COD_CLI = CLIENTES.CODIGO')
    Left = 60
    Top = 210
    object QryPedidosCODIGO: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      ReadOnly = True
    end
    object QryPedidosCOD_CLI: TIntegerField
      FieldName = 'COD_CLI'
      Origin = 'COD_CLI'
      Required = True
    end
    object QryPedidosDATA: TSQLTimeStampField
      FieldName = 'DATA'
      Origin = 'DATA'
      Required = True
      EditMask = '!99/99/0000;1;_'
    end
    object QryPedidosNOME: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOME'
      Origin = 'NOME'
      ProviderFlags = []
    end
    object QryPedidosCIDADE: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'CIDADE'
      Origin = 'CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object QryPedidosUF: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'UF'
      Origin = 'UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object QryPedidosTOTAL: TIntegerField
      FieldName = 'TOTAL'
      Origin = 'TOTAL'
      DisplayFormat = ',0.00'
    end
  end
  object QryPedidos_itens: TFDQuery
    Active = True
    IndexFieldNames = 'COD_PROD'
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT PED.DATA,'
      'ITEM.COD_PED,'
      'ITEM.CODIGO, '
      'ITEM.COD_PROD,'
      'PROD.DESCRICAO,'
      'ITEM.QTDE,'
      'ITEM.PRECO_UNIT,'
      'ITEM.SUBTOTAL'
      'FROM PEDIDOS_ITENS ITEM'
      'INNER JOIN PEDIDOS PED ON ITEM.COD_PED = PED.CODIGO'
      'LEFT JOIN PRODUTOS PROD ON ITEM.COD_PROD = PROD.CODIGO '
      'WHERE CODIGO = :CODIGO')
    Left = 340
    Top = 280
    ParamData = <
      item
        Name = 'CODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QryPedidos_itensDATA: TSQLTimeStampField
      FieldName = 'DATA'
      Origin = 'DATA'
      Required = True
    end
    object QryPedidos_itensCOD_PED: TIntegerField
      FieldName = 'COD_PED'
      Origin = 'COD_PED'
      Required = True
    end
    object QryPedidos_itensCODIGO: TIntegerField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QryPedidos_itensCOD_PROD: TIntegerField
      FieldName = 'COD_PROD'
      Origin = 'COD_PROD'
      Required = True
    end
    object QryPedidos_itensDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 250
    end
    object QryPedidos_itensQTDE: TIntegerField
      FieldName = 'QTDE'
      Origin = 'QTDE'
      Required = True
    end
    object QryPedidos_itensPRECO_UNIT: TSingleField
      FieldName = 'PRECO_UNIT'
      Origin = 'PRECO_UNIT'
      Required = True
    end
    object QryPedidos_itensSUBTOTAL: TIntegerField
      FieldName = 'SUBTOTAL'
      Origin = 'SUBTOTAL'
    end
  end
  object tblClientes: TFDTable
    Active = True
    IndexFieldNames = 'CODIGO'
    Connection = FDConnection1
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'CLIENTES'
    Left = 272
    Top = 32
  end
  object QryProdutos: TFDQuery
    Active = True
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM PRODUTOS')
    Left = 376
    Top = 48
    object QryProdutosCODIGO: TIntegerField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QryProdutosDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 250
    end
    object QryProdutosPRECO: TSingleField
      FieldName = 'PRECO'
      Origin = 'PRECO'
      Required = True
    end
    object QryProdutosESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
      Origin = 'ESTOQUE'
      Required = True
    end
  end
end
