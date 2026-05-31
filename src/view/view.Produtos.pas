unit view.Produtos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, view.Cadastro.Produtos,
  Controller.Produtos, model.Produtos;

type
  TviewProdutos = class(TForm)
    Panel1: TPanel;
    editBuscaProdutos: TEdit;
    btnBuscaProdutos: TBitBtn;
    btnAtualizar: TBitBtn;
    DSProdutos: TDataSource;
    Panel2: TPanel;
    btnCadastrar: TBitBtn;
    btnEditar: TBitBtn;
    btnExcluir: TBitBtn;
    grdProdutos: TDBGrid;
    procedure btnCadastrarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnBuscaProdutosClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  viewProdutos: TviewProdutos;

implementation

{$R *.dfm}

procedure TviewProdutos.btnAtualizarClick(Sender: TObject);
var
  Controller: TProdutosController;
begin
  Controller := TProdutosController.Create;
  Controller.CarregarProdutos;
end;

procedure TviewProdutos.btnBuscaProdutosClick(Sender: TObject);
var
  Pesquisa: string;
begin

end;

procedure TviewProdutos.btnCadastrarClick(Sender: TObject);
var
  Produtos: TviewCadastroProdutos;
begin
  Produtos := TviewCadastroProdutos.Create(Self);
  try
    Produtos.Controller.Novo;
    Produtos.ShowModal;
  finally
    Produtos.free;
  end;
end;

procedure TviewProdutos.btnEditarClick(Sender: TObject);
begin
  viewCadastroProdutos := TviewCadastroProdutos.Create(nil);
  try
    viewCadastroProdutos.Controller.Atualizar;
    viewCadastroProdutos.ShowModal;
  finally
    viewCadastroProdutos.free;
  end;
end;

procedure TviewProdutos.btnExcluirClick(Sender: TObject);
var
  Controller: TProdutosController;
  Codigo: integer;
begin
  if MessageDlg('Deseja excluir o Produto?', mtConfirmation, [mbYES, mbNO], 0) = mrYes
  then
  begin
    Codigo := grdProdutos.DataSource.DataSet.FieldByName('CODIGO').AsInteger;
    Controller := TProdutosController.Create;
    Controller.Excluir(Codigo);
    Controller.CarregarProdutos;
  end;
end;

procedure TviewProdutos.FormShow(Sender: TObject);
var
  Controller: TProdutosController;
begin
  Controller := TProdutosController.Create;
  Controller.CarregarProdutos;
  grdProdutos.DataSource := Controller.GetDataSource;

end;

end.
