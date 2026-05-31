unit model.conexao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Phys.IBBase;

type
  TConexao = class(TDataModule)
    ConexaoDB: TFDConnection;
    QryClientes: TFDQuery;
    tbPRODUTOS: TFDTable;
    tbPRODUTOSCODIGO: TIntegerField;
    tbPRODUTOSDESCRICAO: TWideStringField;
    tbPRODUTOSPRECO: TSingleField;
    tbPRODUTOSESTOQUE: TIntegerField;
    tblPedidos: TFDTable;
    tblPedidosItens: TFDTable;
    tblPedidosCODIGO: TIntegerField;
    tblPedidosCOD_CLI: TIntegerField;
    tblPedidosDATA: TSQLTimeStampField;
    tblPedidosTOTAL: TIntegerField;
    QryPedidos: TFDQuery;
    QryPedidosCODIGO: TIntegerField;
    QryPedidosDATA: TSQLTimeStampField;
    QryPedidosNOME: TWideStringField;
    QryPedidosCIDADE: TWideStringField;
    QryPedidosUF: TWideStringField;
    QryPedidosTOTAL: TIntegerField;
    QryPedidos_itens: TFDQuery;
    QryPedidosCOD_CLI: TIntegerField;
    QryClientesCODIGO: TIntegerField;
    QryClientesNOME: TWideStringField;
    QryClientesCNPJ_CPF: TWideStringField;
    QryClientesEMAIL: TWideStringField;
    QryClientesCIDADE: TWideStringField;
    QryClientesUF: TWideStringField;
    tblPedidosItensCODIGO: TIntegerField;
    tblPedidosItensCOD_PROD: TIntegerField;
    tblPedidosItensQTDE: TIntegerField;
    tblPedidosItensPRECO_UNIT: TSingleField;
    tblPedidosItensSUBTOTAL: TIntegerField;
    tblPedidosItensCOD_PED: TIntegerField;
    tblClientes: TFDTable;
    tblPedidosNOME_CLIENTE: TStringField;
    tblPedidosItensNOME: TStringField;
    QryPedidos_itensDATA: TSQLTimeStampField;
    QryPedidos_itensCOD_PED: TIntegerField;
    QryPedidos_itensCODIGO: TIntegerField;
    QryPedidos_itensCOD_PROD: TIntegerField;
    QryPedidos_itensDESCRICAO: TWideStringField;
    QryPedidos_itensQTDE: TIntegerField;
    QryPedidos_itensPRECO_UNIT: TSingleField;
    QryPedidos_itensSUBTOTAL: TIntegerField;
    QryProdutos: TFDQuery;
    QryProdutosCODIGO: TIntegerField;
    QryProdutosDESCRICAO: TWideStringField;
    QryProdutosPRECO: TSingleField;
    QryProdutosESTOQUE: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Conexao: TConexao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}


end.
