unit view.Produtos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, view.Cadastro.Produtos;

type
  TviewProdutos = class(TForm)
    Panel1: TPanel;
    editBuscaProdutos: TEdit;
    btnBuscaProdutos: TBitBtn;
    BitBtn2: TBitBtn;
    DSProdutos: TDataSource;
    Panel2: TPanel;
    btnCadastrar: TBitBtn;
    btnEditar: TBitBtn;
    btnExcluir: TBitBtn;
    DBGrid1: TDBGrid;
    procedure btnCadastrarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnBuscaProdutosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  viewProdutos: TviewProdutos;

implementation

uses
  model.conexao;

{$R *.dfm}

procedure TviewProdutos.BitBtn2Click(Sender: TObject);
begin
  DSProdutos.DataSet.Refresh;
end;

procedure TviewProdutos.btnBuscaProdutosClick(Sender: TObject);
var
  Pesquisa : string;
begin
  
end;

procedure TviewProdutos.btnCadastrarClick(Sender: TObject);
begin
  viewCadastroProdutos := TviewCadastroProdutos.Create(Self);
  viewCadastroProdutos.DataSource1.DataSet.Insert;
  try
    viewCadastroProdutos.ShowModal;
  finally
    viewCadastroProdutos.free;
  end;
end;

procedure TviewProdutos.btnEditarClick(Sender: TObject);
begin
  viewCadastroProdutos := TviewCadastroProdutos.Create(nil);
  DSProdutos.DataSet.Edit;
  viewCadastroProdutos.ShowModal;
end;

procedure TviewProdutos.btnExcluirClick(Sender: TObject);
begin
  DSProdutos.DataSet.Delete;
  ShowMessage('Cadastro Excluído');
end;

end.
