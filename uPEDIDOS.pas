unit uPEDIDOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TPedidos = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    DSPedidos: TDataSource;
    FDTable1: TFDTable;
    FDTable1CODIGO: TIntegerField;
    FDTable1COD_CLI: TIntegerField;
    FDTable1DATA: TSQLTimeStampField;
    FDTable1TOTAL: TIntegerField;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Pedidos: TPedidos;

implementation

{$R *.dfm}

uses CONEXAO, uPEDIDOS_ITENS;

procedure TPedidos.BitBtn2Click(Sender: TObject);
begin
  DSPedidos.DataSet.Refresh;
end;

procedure TPedidos.BitBtn3Click(Sender: TObject);
begin
  Pedidos_itens := TPedidos_itens.Create(self);
  try
  Pedidos_itens.DataSource1.DataSet.Insert;
  Pedidos_itens.DSItens.DataSet.Insert;
  Pedidos_itens.ShowModal;
  finally
    Pedidos_itens.free;
  end;
end;

procedure TPedidos.BitBtn4Click(Sender: TObject);
begin
  Pedidos_itens := TPedidos_itens.Create(self);
  try
  Pedidos_itens.DataSource1.DataSet.Edit;
  Pedidos_itens.DSItens.DataSet.Edit;
  Pedidos_itens.ShowModal;
  finally
    Pedidos_itens.Free;
  end;
end;

procedure TPedidos.BitBtn5Click(Sender: TObject);
begin
  DM.QryPedidos.SQL.Text := 'DELETE FROM PEDIDOS WHERE CODIGO = :CODIGO';
  DM.QryPedidos.ParamByName('CODIGO').AsInteger :=
  DSPedidos.DataSet.FieldByName('CODIGO').AsInteger;
  DM.QryPedidos.ExecSQL();
  ShowMessage('Pedido excluído');
end;

procedure TPedidos.FormShow(Sender: TObject);
begin
  DSPedidos.DataSet.Open;
end;

end.
