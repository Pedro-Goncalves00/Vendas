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
    btnNovo: TBitBtn;
    btnEditar: TBitBtn;
    btnDeletar: TBitBtn;
    DSPedidos: TDataSource;
    procedure BitBtn2Click(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnDeletarClick(Sender: TObject);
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

procedure TPedidos.btnNovoClick(Sender: TObject);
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

procedure TPedidos.btnEditarClick(Sender: TObject);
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

procedure TPedidos.btnDeletarClick(Sender: TObject);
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
