unit view.Cadastro.Produtos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB,  Vcl.StdCtrls,
  Vcl.Mask, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons;

type
  TviewCadastroProdutos = class(TForm)
    DataSource1: TDataSource;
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
    procedure FormShow(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  viewCadastroProdutos: TviewCadastroProdutos;

implementation

{$R *.dfm}

procedure TviewCadastroProdutos.btnSalvarClick(Sender: TObject);
begin
  DataSource1.dataset.insert;
  viewCadastroProdutos.CloseModal;
end;

procedure TviewCadastroProdutos.FormShow(Sender: TObject);
begin
  if not (DataSource1.DataSet.State in [dsInsert, dsEdit]) then
    DataSource1.DataSet.Insert;
end;

end.
