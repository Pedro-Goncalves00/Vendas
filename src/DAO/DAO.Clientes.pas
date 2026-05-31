unit DAO.Clientes;

interface

uses
  FireDAC.Comp.Client, model.Clientes, DATA.DB, model.conexao;
type
  TClienteDAO = class
    private
      //FDataSource : TDataSource;
      FQuery : TFDQuery;
    public
      constructor Create(AQuery: TFDQuery);
      procedure Inserir(Cliente : TClientes);
      procedure Atulizar(Cliente : TClientes);
      procedure Excluir(ID : Integer);
      function BuscarPorID(ID : Integer) : TClientes;
      function BuscarTodos : TDataSet;
  end;

implementation

{ TClienteDAO }

procedure TClienteDAO.Atulizar(Cliente: TClientes);
begin
  FQuery.SQL.Text := 'UPDATE CLIENTES ' +
                      'SET NOME = :NOME, CNPJ_CPF = :CNPJ_CPF, EMAIL = :EMAIL, CIDADE = :CIDADE, UF = :UF WHERE CODIGO = :CODIGO';
  FQuery.FieldByName('CODIGO').AsInteger;
  FQuery.ParamByName('NOME').AsString := Cliente.NOME;
  FQuery.ParamByName('CNPJ_CPF').AsString := Cliente.CNPJCPF;
  FQuery.ParamByName('EMAIL').AsString := Cliente.EMAIL;
  FQuery.ParamByName('CIDADE').AsString := Cliente.CIDADE;
  FQuery.ParamByName('UF').AsString := Cliente.UF;
  FQuery.ExecSQL;
end;

function TClienteDAO.BuscarPorID(ID: Integer) : TClientes;
begin
  Result := TClientes.Create;

  FQuery.Close;
  FQuery.SQL.Text := 'SELECT * FROM CLIENTES WHERE CODIGO = :CODIGO';
  FQuery.ParamByName('CODIGO').AsInteger := ID;
  FQuery.Open;

  Result.ID := FQuery.FieldByName('CODIGO').AsInteger;
  Result.NOME := Fquery.FieldByName('NOME').AsString;
  Result.CNPJCPF := FQuery.FieldByName('CNPJ_CPF').AsString;
  Result.EMAIL := FQuery.FieldByName('EMAIL').AsString;
  Result.CIDADE := FQuery.FieldByName('CIDADE').AsString;
  Result.UF := Fquery.FieldByName('UF').AsString;
end;

function TClienteDAO.BuscarTodos: TDataSet;
begin
  FQuery.SQL.Text := 'SELECT * FROM CLIENTES ORDER BY 1';
  FQuery.Open;
  Result := FQuery;
end;

constructor TClienteDAO.Create(AQuery: TFDQuery);
begin
  FQuery :=  AQuery;
end;

procedure TClienteDAO.Excluir(ID : Integer);
begin
  FQuery.SQL.Text := 'DELETE FROM CLIENTES WHERE CODIGO = :CODIGO';
  FQuery.ParamByName('CODIGO').AsInteger := ID;
  //FQuery.Open;
  FQuery.ExecSQL;
end;

procedure TClienteDAO.Inserir(Cliente: TClientes);
begin
  FQuery.SQL.Text := 'INSERT INTO CLIENTES (NOME, CNPJ_CPF, EMAIL, CIDADE, UF) VALUES (:NOME, :CNPJ_CPF, :EMAIL, :CIDADE, :UF)';
  FQuery.ParamByName('NOME').AsString := Cliente.NOME;
  FQuery.ParamByName('CNPJ_CPF').AsString := Cliente.CNPJCPF;
  FQuery.ParamByName('EMAIL').AsString := Cliente.EMAIL;
  FQuery.ParamByName('CIDADE').AsString := CLIENTE.CIDADE;
  FQuery.ParamByName('UF').AsString := Cliente.UF;
  FQuery.ExecSQL;
end;

end.
