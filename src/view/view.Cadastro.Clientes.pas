unit view.Cadastro.Clientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons, Controller.Clientes, model.Clientes;

type
  TviewCadastroClientes = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    edtCodigo: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    btnSalvar: TBitBtn;
    btnCancelar: TBitBtn;
    edtNome: TEdit;
    edtCPFCNPJ: TEdit;
    edtEmail: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    procedure btnSalvarClick(Sender: TObject);
    procedure edtCPFCNPJExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtNomeExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  viewCadastroClientes: TviewCadastroClientes;

implementation

{$R *.dfm}

procedure TviewCadastroClientes.btnSalvarClick(Sender: TObject);
var
  ClienteController : TClienteController;
  Cliente : TClientes;
begin
  Cliente := TClientes.create;
  try
    Cliente.NOME := edtNome.Text;
    Cliente.CNPJCPF := edtCPFCNPJ.text;
    Cliente.EMAIL := edtEmail.text;
    Cliente.CIDADE := edtCidade.text;
    Cliente.UF := edtUF.text;

    ClienteController := TClienteController.Create;
  try
    ClienteController.Salvar(Cliente);
  finally
    ClienteController.Free;
  end;
  finally
    Cliente.Free;
  end;
end;


procedure TviewCadastroClientes.btnCancelarClick(Sender: TObject);
begin
 // DataSource1.DataSet.Cancel;
end;

procedure TviewCadastroClientes.edtNomeExit(Sender: TObject);
begin
  //DBEdit4.Color := clWindow;
end;


procedure TviewCadastroClientes.edtCPFCNPJExit(Sender: TObject);
var
  Texto : string;
begin
//  Texto := edtCPFCNPJ.Text;
//
//  if Length(Texto) = 14 then
//    edtCPFCNPJ.Field.EditMask := '00\.000\.000\/0000\-00;00;';
//  if Length(Texto) = 11 then
//   edtCPFCNPJ.Field.EditMask := '000\.000\.000\-00;00;'
end;

procedure TviewCadastroClientes.FormShow(Sender: TObject);
begin
//  if not (DataSource1.DataSet.State in [dsInsert, dsEdit]) then
//    DataSource1.DataSet.Insert;
//  if DBEdit2.Text = '' then
//  DBEdit2.Color := clDkGray
       
end;

end.
