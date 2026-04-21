unit model.Clientes;

interface
type
  TClientes = class
  private
    FEMAIL: string;
    FUF: string;
    FCNPJCPF: string;
    FID: integer;
    FNOME: string;
    FCIDADE: string;
    procedure SetCIDADE(const Value: string);
    procedure SetCNPJCPF(const Value: string);
    procedure SetEMAIL(const Value: string);
    procedure SetID(const Value: integer);
    procedure SetNOME(const Value: string);
    procedure SetUF(const Value: string);
    constructor Create;
    destructor Destroy; override;
  published
    property ID : integer read FID write SetID;
    property NOME : string read FNOME write SetNOME;
    property CNPJCPF : string read FCNPJCPF write SetCNPJCPF;
    property EMAIL : string read FEMAIL write SetEMAIL;
    property CIDADE: string read FCIDADE write SetCIDADE;
    property UF : string read FUF write SetUF;

   end;
implementation

{ TClientes }





constructor TClientes.Create;
begin

end;

destructor TClientes.Destroy;
begin

  inherited;
end;

procedure TClientes.SetCIDADE(const Value: string);
begin
  FCIDADE := Value;
end;

procedure TClientes.SetCNPJCPF(const Value: string);
begin
  FCNPJCPF := Value;
end;

procedure TClientes.SetEMAIL(const Value: string);
begin
  FEMAIL := Value;
end;

procedure TClientes.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TClientes.SetNOME(const Value: string);
begin
  FNOME := Value;
end;

procedure TClientes.SetUF(const Value: string);
begin
  FUF := Value;
end;

end.
