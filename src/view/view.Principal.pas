unit view.Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  view.Clientes, view.Produtos, view.Pedidos;

type
  TviewPrincipal = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnClientes: TBitBtn;
    btnProdutos: TBitBtn;
    btnPedidos: TBitBtn;
    procedure btnClientesClick(Sender: TObject);
    procedure btnProdutosClick(Sender: TObject);
    procedure btnPedidosClick(Sender: TObject);
  private
  public
    { Public declarations }
  end;

var
  viewPrincipal: TviewPrincipal;

implementation

{$R *.dfm}

procedure TviewPrincipal.btnClientesClick(Sender: TObject);
var
  viewClientes : Tviewclientes;
begin
  viewClientes := TviewClientes.Create(self);
  try
    viewClientes.ShowModal;
  finally
    viewClientes.free;
  end;
end;

procedure TviewPrincipal.btnProdutosClick(Sender: TObject);
var
  viewProdutos : TviewProdutos;
begin
   viewProdutos := TviewProdutos.Create(self);
  try
    viewProdutos.ShowModal;
  finally
    viewProdutos.Free;
  end;
end;

procedure TviewPrincipal.btnPedidosClick(Sender: TObject);
var
  viewPedidos : TviewPedidos;
begin
  viewPedidos := TviewPedidos.Create(self);
  try
   viewPedidos.ShowModal;
  finally
    viewPedidos.Free;
  end;
end;

end.
