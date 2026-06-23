unit Controller.Produtos;

interface

uses
  Data.DB, model.Produtos, DAO.Produtos, model.conexao, System.SysUtils;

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
    procedure Salvar;
    procedure Excluir(CODIGO: Integer);
    procedure BusccarCodigo;
    procedure CarregarProdutos;
    procedure Atualizar;
    function GetDataSource: TDataSource;
    procedure Novo;
  published
    { published declarations }
  end;

implementation

{ TProdutosController }

procedure TProdutosController.Atualizar;
begin
  FDAO.Atualizar;
end;

procedure TProdutosController.BusccarCodigo;
begin

end;

procedure TProdutosController.CarregarProdutos;
begin
  FDataSource.DataSet := FDAO.BuscarTodos;
end;

constructor TProdutosController.Create;
begin
  FDAO := TProdutosDAO.Create(conexao.QryProdutos);
  FDataSource := TDataSource.Create(nil);
  FDataSource.DataSet := conexao.QryProdutos;
end;

destructor TProdutosController.Destroy;
begin
  FDAO.Free;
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

procedure TProdutosController.Novo;
begin
  FDAO.Novo;
end;

procedure TProdutosController.Salvar;
var
  Produto: TProdutos;
begin
  Produto := TProdutos.Create;
  try
    if Produto.ESTOQUE <= 0 then
    begin
      raise Exception.Create('Quantidade de ESTOQUE não pode ser igual a zero')
    end;
    FDAO.Inserir;
  finally
    Produto.Free;
  end;
end;

end.
