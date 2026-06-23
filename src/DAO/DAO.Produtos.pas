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
    procedure Inserir;
    procedure Atualizar;
    procedure Excluir (CODIGO : Integer);
    function BuscarPorCodigo (CODIGO :integer) : TProdutos;
    function BuscarTodos :TDataSet;
    property Query: TFDQuery read FQuery;
    procedure Novo;
  published
    { published declarations }
  end;

implementation

{ TProdutosDAO }

procedure TProdutosDAO.Atualizar;
begin
  FQuery.Edit;
end;

function TProdutosDAO.BuscarPorCodigo(CODIGO: integer): TProdutos;
begin

end;

function TProdutosDAO.BuscarTodos: TDataSet;
begin
  FQuery.SQL.Text := 'SELECT CODIGO, DESCRICAO, PRECO, ESTOQUE FROM PRODUTOS WHERE 1=1';
  FQuery.FieldByName('DESCRICAO').DisplayWidth := 8;
//  TNumericField(FQuery.FieldByName('PRECO')).DisplayFormat := 'R$ ,0.00 ';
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

procedure TProdutosDAO.Inserir;
begin
  if FQuery.State in [dsEdit, dsInsert] then
  FQuery.Post;
end;

procedure TProdutosDAO.Novo;
begin
  FQuery.Append;
end;

end.
