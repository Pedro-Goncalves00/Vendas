unit CadastroClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons, CONEXAO;

type
  TForm4 = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure DBEdit3Enter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.dfm}

procedure TForm4.BitBtn1Click(Sender: TObject);
begin
  DataSource1.DataSet.Insert;
end;


procedure TForm4.BitBtn2Click(Sender: TObject);
begin
  DataSource1.DataSet.Cancel;
end;

procedure TForm4.DBEdit3Enter(Sender: TObject);
begin
  DBEdit3.Field.EditMask := '';
end;

procedure TForm4.DBEdit3Exit(Sender: TObject);
var
  Texto : string;
begin
  Texto := DBEdit3.Text;

  if Length(Texto) = 11 then
    DBEdit3.Field.EditMask := '00\.000\.000\/0000\-00;00;_';
  if Length(Texto) = 14 then
   DBEdit3.Field.EditMask := '000\.000\.000\-00;0;_'
end;

procedure TForm4.FormShow(Sender: TObject);
begin
  if not (DataSource1.DataSet.State in [dsInsert, dsEdit]) then
    DataSource1.DataSet.Insert;
  if DBEdit2.Text = '' then
  DBEdit2.Color := clDkGray;
end;

end.
