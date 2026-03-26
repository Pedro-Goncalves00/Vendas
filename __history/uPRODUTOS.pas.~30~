unit uPRODUTOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, CONEXAO , uCadastroProdutos;

type
  TForm3 = class(TForm)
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
  Form3: TForm3;

implementation

{$R *.dfm}

procedure TForm3.BitBtn2Click(Sender: TObject);
begin
  DSProdutos.DataSet.Refresh;
end;

procedure TForm3.btnBuscaProdutosClick(Sender: TObject);
var
  Pesquisa : string;
begin
  Pesquisa := editBuscaProdutos.Text;
  DM.QryProdutos.SQL.Text := ('SELECT * FROM PRODUTOS WHERE DESCRICAO CONTAINING :DESCRICAO');
  DM.QryProdutos.ParamByName('DESCRICAO').AsString := Pesquisa;
  DM.QryProdutos.Open;
end;

procedure TForm3.btnCadastrarClick(Sender: TObject);
begin
  Produtos := TProdutos.Create(Self);
  Produtos.DataSource1.DataSet.Insert;
  try
    Produtos.ShowModal;
  finally
    Produtos.free;
  end;
end;

procedure TForm3.btnEditarClick(Sender: TObject);
begin
  Produtos := TProdutos.Create(nil);
  DSProdutos.DataSet.Edit;
  Produtos.ShowModal;
end;

procedure TForm3.btnExcluirClick(Sender: TObject);
begin
  DSProdutos.DataSet.Delete;
  ShowMessage('Cadastro Excluído');
end;

end.
