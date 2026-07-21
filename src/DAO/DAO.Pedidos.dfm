object DaoPedidos: TDaoPedidos
  Height = 331
  Width = 461
  object QryPedidos: TFDQuery
    Active = True
    Connection = Conexao.ConexaoDB
    SQL.Strings = (
      
        'SELECT PEDIDOS.CODIGO, PEDIDOS.COD_CLI, CLIENTES.NOME, PEDIDOS.D' +
        'ATA, PEDIDOS.TOTAL FROM PEDIDOS'
      'INNER JOIN CLIENTES ON CLIENTES.CODIGO = PEDIDOS.COD_CLI')
    Left = 128
    Top = 56
  end
  object QryPedidosItens: TFDQuery
    Active = True
    IndexFieldNames = 'COD_PED'
    MasterSource = DsPedidos
    MasterFields = 'CODIGO'
    Connection = Conexao.ConexaoDB
    SQL.Strings = (
      'SELECT * FROM PEDIDOS_ITENS WHERE COD_PED = :COD_PED')
    Left = 232
    Top = 56
    ParamData = <
      item
        Name = 'COD_PED'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object DsPedidos: TDataSource
    DataSet = Conexao.QryPedidos
    Left = 32
    Top = 32
  end
end
