unit model.Produtos;

interface

Type
  TProdutos = class
  private
    FDESCRICAO: string;
    FCODIGO: integer;
    FPRECO: currency;
    FESTOQUE: integer;
    procedure SetDESCRICAO(const Value: string);
    procedure SetPRECO(const Value: currency);
    procedure SetESTOQUE(const Value: integer);
    procedure SetCODIGO(const Value: integer);
  protected
    { protected declarations }
  public
    property CODIGO: integer read FCODIGO write SetCODIGO;
    property DESCRICAO: string read FDESCRICAO write SetDESCRICAO;
    property PRECO: currency read FPRECO write SetPRECO;
    property ESTOQUE: integer read FESTOQUE write SetESTOQUE;
  published

  end;

implementation

{ TProdutos }



procedure TProdutos.SetCODIGO(const Value: integer);
begin
  FCODIGO := Value;
end;

procedure TProdutos.SetDESCRICAO(const Value: string);
begin
  FDESCRICAO := Value;
end;

procedure TProdutos.SetESTOQUE(const Value: integer);
begin
  FESTOQUE := Value;
end;

procedure TProdutos.SetPRECO(const Value: currency);
begin
  FPRECO := Value;
end;

end.
