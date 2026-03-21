program Vendas;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {Form1},
  CONEXAO in 'CONEXAO.pas' {DM: TDataModule},
  uCLIENTES in 'uCLIENTES.pas' {Form2},
  uPRODUTOS in 'uPRODUTOS.pas' {Form3},
  CadastroClientes in 'CadastroClientes.pas' {Form4},
  uCadastroProdutos in 'uCadastroProdutos.pas' {Produtos},
  uPEDIDOS in 'uPEDIDOS.pas' {Pedidos},
  uPEDIDOS_ITENS in 'uPEDIDOS_ITENS.pas' {Pedidos_itens};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TForm4, Form4);
  Application.CreateForm(TProdutos, Produtos);
  Application.CreateForm(TPedidos, Pedidos);
  Application.CreateForm(TPedidos_itens, Pedidos_itens);
  Application.Run;
end.
