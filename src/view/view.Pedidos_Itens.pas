unit view.Pedidos_Itens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TviewPedidos_itens = class(TForm)
    DataSource1: TDataSource;
    DSItens: TDataSource;
    DBGrid2: TDBGrid;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    edtData: TDBEdit;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    FDTable1: TFDTable;
    FDTable2: TFDTable;
    FDTable2CODIGO: TIntegerField;
    FDTable2COD_CLI: TIntegerField;
    FDTable2DATA: TSQLTimeStampField;
    FDTable2TOTAL: TIntegerField;
    DBNavigator1: TDBNavigator;
    BitBtn3: TBitBtn;
    FDTable1COD_PED: TIntegerField;
    FDTable1CODIGO: TIntegerField;
    FDTable1COD_PROD: TIntegerField;
    FDTable1QTDE: TIntegerField;
    FDTable1PRECO_UNIT: TSingleField;
    FDTable1SUBTOTAL: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  viewPedidos_itens: TviewPedidos_itens;

implementation

{$R *.dfm}


procedure TviewPedidos_itens.BitBtn1Click(Sender: TObject);
begin
  DataSource1.DataSet.Insert;
  DSItens.DataSet.Insert;
end;

procedure TviewPedidos_itens.BitBtn2Click(Sender: TObject);
begin
  viewPedidos_itens.close;
end;

procedure TviewPedidos_itens.BitBtn3Click(Sender: TObject);
begin
//  if not DSItens.DataSet.IsEmpty then
    //DSItens.DataSet.Delete;
//    DM.QryPedidos_itens.SQL.Text := 'DELETE FROM PEDIDOS_ITENS WHERE CODIGO = :CODIGO';
//    DM.QryPedidos_itens.ParamByName('CODIGO').AsInteger :=
//    DSItens.DataSet.FieldByName('CODIGO').AsInteger;
//    DM.QryPedidos_itens.ExecSQL;

end;

procedure TviewPedidos_itens.FormShow(Sender: TObject);
begin
//  edtData.Text := DateToStr(Now);
//  if not (DataSource1.DataSet.State in
//  [dsInsert, dsEdit]) then
//    DataSource1.DataSet.Insert;
//    DBEdit1.SetFocus;

end;

end.
