unit view.Cadastro.Clientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons, Controller.Clientes, model.Clientes;

type
  TviewCadastroClientes = class(TForm)
    //FController : TClienteController;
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
    procedure edtNomeExit(Sender: TObject);
    procedure edtCPFCNPJKeyPress(Sender: TObject; var Key: Char);
  private
    FIDCliente : Integer;
  public
    property IDCliente : Integer read FIDCliente write FIDCliente;
  end;

var
  viewCadastroClientes: TviewCadastroClientes;

implementation

{$R *.dfm}

procedure TviewCadastroClientes.btnSalvarClick(Sender: TObject);
var
  ClienteController: TClienteController;
  Cliente: TClientes;
begin
  Cliente := TClientes.create;
  ClienteController := TClienteController.create;
  try
    Cliente.ID := StrToIntDef(edtCodigo.Text, 0);
    Cliente.NOME := edtNome.Text;
    Cliente.CNPJCPF := edtCPFCNPJ.Text;
    Cliente.EMAIL := edtEmail.Text;
    Cliente.CIDADE := edtCidade.Text;
    Cliente.UF := edtUF.Text;
    try
      ClienteController.Salvar(Cliente);
    except
      on E: Exception do
        ShowMessage(E.Message);
    end;
  finally
    ClienteController.Free;
    Cliente.Free;
  end;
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

procedure TviewCadastroClientes.edtCPFCNPJKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (key in ['0'.. '9', #8]) then
  begin
    key := #0;
  end;
end;

procedure TviewCadastroClientes.FormShow(Sender: TObject);
var
  Controller : TClienteController;
  Clientes : TClientes;
begin
  if FIDCliente > 0 then
  begin
    Controller := TClienteController.Create;

    try
      Clientes := Controller.Buscar(FIDCliente);

      try
        edtCodigo.Text := Clientes.ID.ToString;
        edtNome.Text := Clientes.NOME;
        edtCPFCNPJ.text := Clientes.CNPJCPF;
        edtEmail.Text := Clientes.EMAIL;
        edtCidade.Text := Clientes.CIDADE;
        edtUF.text := Clientes.UF;
      finally
        Clientes.Free;
      end;
    finally
      Controller.Free;
    end;
  end;

  edtNome.SetFocus;
end;

end.
