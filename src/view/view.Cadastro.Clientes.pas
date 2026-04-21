unit view.Cadastro.Clientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons;

type
  TviewCadastroClientes = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    edtCPFCNPJ: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    btnSalvar: TBitBtn;
    btnCancelar: TBitBtn;
    DataSource1: TDataSource;
    procedure btnSalvarClick(Sender: TObject);
    procedure edtCPFCNPJExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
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
begin
  if edtCPFCNPJ.text = '' then
    ShowMessage('Campo de CPF/CNPJ não pode ser vazio');
  //DataSource1.DataSet.Insert;
end;


procedure TviewCadastroClientes.btnCancelarClick(Sender: TObject);
begin
 // DataSource1.DataSet.Cancel;
end;

procedure TviewCadastroClientes.DBEdit2Exit(Sender: TObject);
begin
  //DBEdit4.Color := clWindow;
end;


procedure TviewCadastroClientes.edtCPFCNPJExit(Sender: TObject);
var
  Texto : string;
begin
  Texto := edtCPFCNPJ.Text;

  if Length(Texto) = 14 then
    edtCPFCNPJ.Field.EditMask := '00\.000\.000\/0000\-00;00;';
  if Length(Texto) = 11 then
   edtCPFCNPJ.Field.EditMask := '000\.000\.000\-00;00;'
end;

procedure TviewCadastroClientes.FormShow(Sender: TObject);
begin
//  if not (DataSource1.DataSet.State in [dsInsert, dsEdit]) then
//    DataSource1.DataSet.Insert;
//  if DBEdit2.Text = '' then
//  DBEdit2.Color := clDkGray
       
end;

end.
