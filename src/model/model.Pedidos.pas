unit model.Pedidos;

interface

type
  TPedidos = class
  private
    FCodigo: integer;
    FCodigoCliente: integer;
    FData: integer;
    FTotal: double;
    procedure SetCodigo(const Value: integer);
    procedure SetCodigoCliente(const Value: integer);
    procedure SetData(const Value: integer);
    procedure SetTotal(const Value: double);
    { private declarations }
  protected
    { protected declarations }
  public
    { public declarations }
    property Codigo: integer read FCodigo write SetCodigo;
    property CodClie: integer read FCodigoCliente write SetCodigoCliente;
    property Data: integer  read FData write SetData;
    property Total: double read FTotal write SetTotal;

  published
    { published declarations }
  end;

implementation

{ TModelPedidos }

procedure TPedidos.SetCodigo(const Value: integer);
begin
  FCodigo := Value;
end;

procedure TPedidos.SetCodigoCliente(const Value: integer);
begin
  FCodigoCliente := Value;
end;

procedure TPedidos.SetData(const Value: integer);
begin
  FData := Value;
end;

procedure TPedidos.SetTotal(const Value: double);
begin
  FTotal := Value;
end;

end.
