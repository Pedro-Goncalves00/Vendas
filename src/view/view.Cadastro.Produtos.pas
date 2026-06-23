unit view.Cadastro.Produtos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls,
  Vcl.Mask, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons, Controller.Produtos,
  model.Produtos, DAO.Produtos;

type
  TviewCadastroProdutos = class(TForm)
    dsCadastroProdutos: TDataSource;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    edtEstoque: TDBEdit;
    Panel1: TPanel;
    btnSalvar: TBitBtn;
    btnCancelar: TBitBtn;
    procedure btnSalvarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);

  private

  published
  public
  var
    Controller: TProdutosController;
  end;

var
  viewCadastroProdutos: TviewCadastroProdutos;

implementation

{$R *.dfm}

procedure TviewCadastroProdutos.btnSalvarClick(Sender: TObject);
begin
  try
    Controller.Salvar;
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
    edtEstoque.SetFocus;
end;

procedure TviewCadastroProdutos.FormCreate(Sender: TObject);
begin
  Controller := TProdutosController.Create;
  dsCadastroProdutos.DataSet := Controller.GetDataSource.DataSet;
end;

procedure TviewCadastroProdutos.FormDestroy(Sender: TObject);
begin
  Controller.Free;
end;

end.
