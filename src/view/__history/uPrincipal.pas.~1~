unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, uCLIENTES, uPRODUTOS, uPEDIDOS;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
  TForm2.Create(nil);
  uCLIENTES.Form2.ShowModal;
end;

procedure TForm1.BitBtn2Click(Sender: TObject);
begin
  TForm3.Create(nil);
  uPRODUTOS.Form3.ShowModal;
end;

procedure TForm1.BitBtn3Click(Sender: TObject);
begin
  TPedidos.Create(nil);
  uPEDIDOS.Pedidos.ShowModal;
end;

end.
