unit view.Clientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, view.Cadastro.Clientes,
   Controller.Clientes, Vcl.Menus;

type
  TviewClientes = class(TForm)
    Panel1: TPanel;
    grdClientes: TDBGrid;
    DSClientes: TDataSource;
    edtPesquisaCliente: TEdit;
    bntBuscarClientes: TBitBtn;
    btnAtualizar: TBitBtn;
    Panel2: TPanel;
    btnCadastrar: TBitBtn;
    btnEditar: TBitBtn;
    btnExcluir: TBitBtn;
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure bntBuscarClientesClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  viewClientes: TviewClientes;

implementation

uses
  model.Clientes;

{$R *.dfm}

procedure TviewClientes.btnAtualizarClick(Sender: TObject);
var
  Controller : TClienteController;
begin
  Controller := TClienteController.Create;
  Controller.CarregarClientes;
end;

procedure TviewClientes.btnEditarClick(Sender: TObject);
var
  ID : Integer;
  Tela : TviewCadastroClientes;
begin
  ID := grdClientes.DataSource.DataSet.FieldByName('CODIGO').AsInteger;
  Tela := TviewCadastroClientes.Create(Self);

  try
    Tela.IDCliente := ID;

    Tela.ShowModal;
  finally
    Tela.Free;
  end;
end;

procedure TviewClientes.btnExcluirClick(Sender: TObject);
var
  Controller : TClienteController;
  Cliente: Integer;
begin
  if MessageDlg('Você deseja exluir este Cadastro?', mtConfirmation,
    [mbYes, mbNO], 0) = mrYes then
    begin
      Cliente := grdClientes.DataSource.DataSet.FieldByName('CODIGO').AsInteger;
      Controller := TClienteController.Create;
      Controller.Excluir(Cliente);
      Controller.CarregarClientes;
    end;
end;

procedure TviewClientes.bntBuscarClientesClick(Sender: TObject);
var
  Pesquisa: string;
  Controller: TClienteController;
  Codigo: Integer;
begin
  Codigo := grdClientes.DataSource.DataSet.FieldByName('CODIGO').AsInteger;
  Controller := TClienteController.Create;
  Controller.Buscar(Codigo);
end;

procedure TviewClientes.btnCadastrarClick(Sender: TObject);
var
  viewCadastroClientes : TviewCadastroClientes;
begin
  viewCadastroClientes := TviewCadastroClientes.Create(Self);
  try
    viewCadastroClientes.ShowModal;
  finally
    viewCadastroClientes.Free;
  end;
end;

procedure TviewClientes.FormShow(Sender: TObject);
var
  Controller : TClienteController;
  Texto : integer;
begin
  Controller := TClienteController.Create;
  Controller.CarregarClientes;
  grdClientes.DataSource := Controller.GetDataSource;

end;

end.
