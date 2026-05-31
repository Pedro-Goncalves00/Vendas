unit Controller.Produtos;

interface

uses
  Data.DB, model.Produtos, DAO.Produtos, model.conexao;

Type
  TProdutosController = class
  private
    FDAO: TProdutosDAO;
    FDataSource: TDataSource;
  protected
    { protected declarations }
  public
    Constructor Create;
    Destructor Destroy; Override;
    procedure Salvar(Produtos: TProdutos);
    procedure Excluir(CODIGO: Integer);
    procedure BusccarCodigo(CODIDO: TProdutos);
    procedure CarregarProdutos;
    procedure Atualizar(Produtos: TProdutos);
    function GetDataSource: TDataSource;
  published
    { published declarations }
  end;

implementation

{ TProdutosController }

procedure TProdutosController.Atualizar(Produtos: TProdutos);
begin

end;

procedure TProdutosController.BusccarCodigo(CODIDO: TProdutos);
begin

end;

procedure TProdutosController.CarregarProdutos;
begin
  FDataSource.DataSet := FDAO.BuscarTodos;
end;

constructor TProdutosController.Create;
begin
  FDAO := TProdutosDAO.Create(Conexao.QryProdutos);
  FDataSource := TDataSource.Create(nil);
  FDataSource.DataSet := Conexao.QryProdutos;
end;

destructor TProdutosController.Destroy;
begin

  inherited;
end;

procedure TProdutosController.Excluir(CODIGO: Integer);
begin
  FDAO.Excluir(CODIGO);
end;

function TProdutosController.GetDataSource: TDataSource;
begin
  Result := FDataSource;
end;

procedure TProdutosController.Salvar(Produtos: TProdutos);
begin

end;

end.
