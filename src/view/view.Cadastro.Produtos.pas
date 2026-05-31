unit view.Cadastro.Produtos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB,  Vcl.StdCtrls,
  Vcl.Mask, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons, Controller.Produtos,
  model.Produtos, DAO.Produtos;

type
  TviewCadastroProdutos = class(TForm)
    dsCadastroProdutos: TDataSource;
    FController: TProdutosController;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Panel1: TPanel;
    btnSalvar: TBitBtn;
    btnCancelar: TBitBtn;
    procedure btnSalvarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    property Controller: TProdutosController read FController;
  private
    FDAO : TProdutosDAO;
  public
    { Public declarations }
  end;

var
  viewCadastroProdutos: TviewCadastroProdutos;

implementation

{$R *.dfm}

procedure TviewCadastroProdutos.btnSalvarClick(Sender: TObject);
begin
  FController.Salvar;
end;

procedure TviewCadastroProdutos.FormCreate(Sender: TObject);
begin
  FController := TProdutosController.Create;
  FController.CarregarProdutos;
  dsCadastroProdutos.DataSet := FController.GetDataSource.DataSet;
end;

procedure TviewCadastroProdutos.FormDestroy(Sender: TObject);
begin
  FController.Free;
end;

procedure TviewCadastroProdutos.FormShow(Sender: TObject);
begin
  //FController.Novo;
end;

end.
