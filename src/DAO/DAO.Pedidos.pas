unit DAO.Pedidos;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, model.conexao;

type
  TDaoPedidos = class(TDataModule)
    QryPedidos: TFDQuery;
    QryPedidosItens: TFDQuery;
    DsPedidos: TDataSource;
  private
    { Private declarations }
  public
    Constructor Create (AOwner: TComponent); override;
    procedure Inserir;
    procedure Novo;
    procedure Atualizar;
    procedure Excluir;
    function BuscarTodos : TDataSet;
  end;

var
  DaoPedidos: TDaoPedidos;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDaoPedidos }

procedure TDaoPedidos.Atualizar;
begin

end;

function TDaoPedidos.BuscarTodos: TDataSet;
begin
  QryPedidos.SQL.Text := 'SELECT PEDIDOS.CODIGO, PEDIDOS.COD_CLI, CLIENTES.NOME, PEDIDOS.DATA, PEDIDOS.TOTAL FROM PEDIDOS ' +
                          'INNER JOIN CLIENTES ON CLIENTES.CODIGO = PEDIDOS.COD_CLI';
  QryPedidos.Open;
  Result := QryPedidos;
end;

constructor TDaoPedidos.Create(AOwner : TComponent);
begin
  inherited Create(AOwner);

  QryPedidos.Connection := Conexao.ConexaoDB;
end;

procedure TDaoPedidos.Excluir;
begin

end;

procedure TDaoPedidos.Inserir;
begin

end;

procedure TDaoPedidos.Novo;
begin
  QryPedidos.Append;
end;

end.
