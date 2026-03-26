unit uCLIENTES;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids, CONEXAO, CadastroClientes,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons;

type
  TForm2 = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    DSClientes: TDataSource;
    edtPesquisaCliente: TEdit;
    bntBuscarClientes: TBitBtn;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    btnCadastrar: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    procedure BitBtn2Click(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure bntBuscarClientesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.BitBtn2Click(Sender: TObject);
begin
  DSClientes.DataSet.Refresh;
end;

procedure TForm2.BitBtn4Click(Sender: TObject);
begin
  Form4 := TForm4.Create(nil);
  DSClientes.DataSet.Edit;
  Form4.ShowModal;
end;

procedure TForm2.BitBtn5Click(Sender: TObject);
begin
  DSClientes.DataSet.Delete;
  ShowMessage('Cadastro excluído');
end;

procedure TForm2.bntBuscarClientesClick(Sender: TObject);
var
  Pesquisa : string;
begin
  Pesquisa := edtPesquisaCliente.Text;
  DM.QryClientes.SQL.Text := ('SELECT * FROM CLIENTES WHERE NOME CONTAINING :NOME' );
  DM.QryClientes.ParamByName('NOME').AsString := Pesquisa;
  DM.QryClientes.Open;
end;

procedure TForm2.btnCadastrarClick(Sender: TObject);
begin
  Form4 := TForm4.Create(Self);
  Form4.DataSource1.DataSet.Insert;
  try
    Form4.ShowModal;
  finally
    Form4.Free;
  end;
end;

end.
