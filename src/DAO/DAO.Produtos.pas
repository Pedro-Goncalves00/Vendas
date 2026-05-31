unit DAO.Produtos;

interface

uses
  FireDAC.Comp.Client, model.Produtos, model.conexao, DATA.DB;

type
  TProdutosDAO = class
  private
   FQuery : TFDQuery;
  protected
    { protected declarations }
  public
  constructor Create (AQuery : TFDQuery);
    procedure Inserir (Produtos : TProdutos);
    procedure Atualizar(Produtos : TProdutos);
    procedure Excluir (CODIGO : Integer);
    function BuscarPorCodigo (CODIGO :integer) : TProdutos;
    function BuscarTodos :TDataSet;
  published
    { published declarations }
  end;

implementation

{ TProdutosDAO }

procedure TProdutosDAO.Atualizar(Produtos: TProdutos);
begin

end;

function TProdutosDAO.BuscarPorCodigo(CODIGO: integer): TProdutos;
begin

end;

function TProdutosDAO.BuscarTodos: TDataSet;
begin
  FQuery.SQL.Text := 'SELECT * FROM PRODUTOS';
  FQuery.Open;
  Result := FQuery;
end;

constructor TProdutosDAO.Create(AQuery: TFDQuery);
begin
  FQuery := AQuery;
end;

procedure TProdutosDAO.Excluir(CODIGO: Integer);
begin
  FQuery.SQL.Text := 'DELETE FROM PRODUTOS WHERE CODIGO = :CODIGO';
  FQuery.ParamByName('CODIGO').AsInteger := CODIGO;
  FQuery.ExecSQL;
end;

procedure TProdutosDAO.Inserir(Produtos: TProdutos);
begin

end;

end.
