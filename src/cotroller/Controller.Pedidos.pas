unit Controller.Pedidos;

interface

uses
  model.Pedidos, DAO.Pedidos, Data.DB, model.conexao;

type
  TPedidosController = class
  private
    DAO : TDaoPedidos;
    FDataSource: TDataSource;
  protected
    { protected declarations }
  public
    Constructor Create;
    destructor Destroy; override;
    procedure Salvar(Pedidos : TPedidos);
    procedure Atualizar(Pedidos : TPedidos);
    function GetDataSource : TDataSource;
    procedure CarregarPedidos;

  published
    { published declarations }
  end;

implementation

{ TPedidosController }

procedure TPedidosController.Atualizar(Pedidos: TPedidos);
begin

end;

procedure TPedidosController.CarregarPedidos;
begin
  FDataSource.DataSet := DAO.BuscarTodos;
end;

constructor TPedidosController.Create;
begin
  DAO := TDAOPedidos.Create(nil);
  FDataSource := TDataSource.Create(nil);
end;

destructor TPedidosController.Destroy;
begin
  DAO.Free;
  inherited;
end;

function TPedidosController.GetDataSource: TDataSource;
begin
  Result := DAO.DsPedidos;
end;

procedure TPedidosController.Salvar(Pedidos: TPedidos);
begin

end;

end.
