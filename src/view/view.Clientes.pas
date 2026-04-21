unit view.Clientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, view.Cadastro.Clientes,
   Controller.Clientes;

type
  TviewClientes = class(TForm)
    Panel1: TPanel;
    grdClientes: TDBGrid;
    DSClientes: TDataSource;
    edtPesquisaCliente: TEdit;
    bntBuscarClientes: TBitBtn;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    btnCadastrar: TBitBtn;
    BitBtn4: TBitBtn;
    btnExcluir: TBitBtn;
    procedure BitBtn2Click(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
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

procedure TviewClientes.BitBtn2Click(Sender: TObject);
var
  Controller : TClienteController;
begin
  Controller := TClienteController.Create;
  Controller.CarregarClientes;
end;

procedure TviewClientes.BitBtn4Click(Sender: TObject);
begin
  viewCadastroClientes := TviewCadastroClientes.Create(nil);
  DSClientes.DataSet.Edit;
  viewCadastroClientes.ShowModal;
end;

procedure TviewClientes.btnExcluirClick(Sender: TObject);
var
  Controller : TClienteController;
  Cliente: Integer;
begin
  Cliente := grdClientes.DataSource.DataSet.FieldByName('CODIGO').AsInteger;
  Controller := TClienteController.Create;
  Controller.Excluir(Cliente);
  //ShowMessage('Cadastro excluído');
  Controller.CarregarClientes;
end;

procedure TviewClientes.bntBuscarClientesClick(Sender: TObject);
var
  Pesquisa : string;
begin

end;

procedure TviewClientes.btnCadastrarClick(Sender: TObject);
var
  viewCadastroClientes : TviewCadastroClientes;
begin
  viewCadastroClientes := TviewCadastroClientes.Create(Self);
  //viewCadastroClientes.DataSource1.DataSet.Insert;
  try
    viewCadastroClientes.ShowModal;
  finally
    viewCadastroClientes.Free;
  end;
end;

procedure TviewClientes.FormShow(Sender: TObject);
var
  Controller : TClienteController;
begin
  Controller := TClienteController.Create;
  Controller.CarregarClientes;
  grdClientes.DataSource := Controller.GetDataSource;
end;

end.
