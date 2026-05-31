unit Controller.Clientes;

interface

uses
  DAO.Clientes, model.Clientes, model.conexao, DATA.DB, System.SysUtils;
type
  TClienteController = class
    private
      FDAO : TClienteDAO;
      FDataSource : TDataSource;
    function Controller(ID: Integer): TClientes;
    public
      Constructor Create;
      destructor Destroy; override;
      procedure Salvar(Cliente: TClientes);
      procedure Excluir(ID : Integer);
      function Buscar(ID: Integer): TClientes;
      procedure CarregarClientes;
      procedure Atualizar(Cliente : TClientes);
      function GetDataSource : TDataSource;
  end;

implementation

{ TClienteController }

function TClienteController.Controller(ID: Integer): TClientes;
begin

end;

procedure TClienteController.Atualizar(Cliente: TClientes);
var
  DAO : TClienteDAO;
begin
  DAO := TClienteDAO.Create(nil);
  try
    DAO.Atulizar(Cliente);
  finally
    DAO.Free;
  end;
end;

function TClienteController.Buscar(ID: Integer): TClientes;
begin
  ResulT := FDAO.BuscarPorID(ID);
end;

procedure TClienteController.CarregarClientes;
begin
  FDataSource.DataSet := FDAO.BuscarTodos;
end;

constructor TClienteController.Create;
begin
  FDAO := TClienteDAO.Create(Conexao.QryClientes);
  FDataSource := TDataSource.Create(nil);
  FDataSource.DataSet := Conexao.QryClientes;
end;

destructor TClienteController.Destroy;
begin
  FDAO.Free;
  FDataSource.Free;
  inherited;
end;

procedure TClienteController.Excluir(ID : Integer);
begin
  FDAO.Excluir(ID);
end;



function TClienteController.GetDataSource: TDataSource;
begin
  Result := FDataSource;
end;

procedure TClienteController.Salvar(Cliente: TClientes);
begin
  if Cliente.NOME = '' then
    raise Exception.Create('Nome do Cliente não pode ser vazio');
  if Cliente.ID = 0 then
    FDAO.Inserir(Cliente)
  else
    FDAO.Atulizar(Cliente)
end;

end.
