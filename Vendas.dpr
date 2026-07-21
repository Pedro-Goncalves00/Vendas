program Vendas;













uses
  Vcl.Forms,
  model.conexao in 'src\model\conexao\model.conexao.pas' {Conexao: TDataModule},
  view.Cadastro.Clientes in 'src\view\view.Cadastro.Clientes.pas' {viewCadastroClientes},
  view.Cadastro.Produtos in 'src\view\view.Cadastro.Produtos.pas' {viewCadastroProdutos},
  view.Clientes in 'src\view\view.Clientes.pas' {viewClientes},
  view.Pedidos_Itens in 'src\view\view.Pedidos_Itens.pas' {viewPedidos_itens},
  view.Principal in 'src\view\view.Principal.pas' {viewPrincipal},
  view.Produtos in 'src\view\view.Produtos.pas' {viewProdutos},
  view.Pedidos in 'src\view\view.Pedidos.pas' {viewPedidos},
  model.Clientes in 'src\model\model.Clientes.pas',
  DAO.Clientes in 'src\DAO\DAO.Clientes.pas',
  Controller.Clientes in 'src\cotroller\Controller.Clientes.pas',
  Controller.Produtos in 'src\cotroller\Controller.Produtos.pas',
  model.Produtos in 'src\model\model.Produtos.pas',
  DAO.Produtos in 'src\DAO\DAO.Produtos.pas' {DataModule1: TDataModule},
  DAO.Pedidos in 'src\DAO\DAO.Pedidos.pas' {DaoPedidos: TDataModule},
  model.Pedidos in 'src\model\model.Pedidos.pas',
  Controller.Pedidos in 'src\cotroller\Controller.Pedidos.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TviewPrincipal, viewPrincipal);
  Application.CreateForm(TConexao, Conexao);
  Application.CreateForm(TDaoPedidos, DaoPedidos);
  Application.Run;
end.
