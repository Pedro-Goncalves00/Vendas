unit view.Pedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, view.Pedidos_Itens;

type
  TviewPedidos = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    grdPedidos: TDBGrid;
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
  viewPedidos: TviewPedidos;

implementation

uses
  Controller.Pedidos;

{$R *.dfm}


procedure TviewPedidos.BitBtn2Click(Sender: TObject);
begin
  DSPedidos.DataSet.Refresh;
end;

procedure TviewPedidos.btnNovoClick(Sender: TObject);
begin
  viewPedidos_Itens := TviewPedidos_itens.Create(self);
  try
//  viewPedidos.DataSource1.DataSet.Insert;
//  viewPedidos.DSItens.DataSet.Insert;
  viewPedidos.ShowModal;
  finally
    viewPedidos.free;
  end;
end;

procedure TviewPedidos.btnEditarClick(Sender: TObject);
begin
//  viewPedidos := TviewPedidos_itens.Create(self);
//  try
//  viewPedidos.DataSource1.DataSet.Edit;
//  viewPedidos.DSItens.DataSet.Edit;
//  viewPedidos.ShowModal;
//  finally
//    viewPedidos.Free;
//  end;
end;

procedure TviewPedidos.btnDeletarClick(Sender: TObject);
begin
//  DM.QryPedidos.SQL.Text := 'DELETE FROM PEDIDOS WHERE CODIGO = :CODIGO';
//  DM.QryPedidos.ParamByName('CODIGO').AsInteger :=
//  DSPedidos.DataSet.FieldByName('CODIGO').AsInteger;
//  DM.QryPedidos.ExecSQL;
//  ShowMessage('Pedido excluído');
end;

procedure TviewPedidos.FormShow(Sender: TObject);
var
  Controller : TPedidosController;
begin
  Controller := TPedidosController.Create;
  Controller.CarregarPedidos;
  grdPedidos.DataSource := Controller.GetDataSource;
end;

end.
