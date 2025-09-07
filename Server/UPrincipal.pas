unit UPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Horse,
  Horse.BasicAuthentication,
  System.JSON,
  Horse.Jhonson,
  DataSet.Serialize;

type
  TFrmPrincipal = class(TForm)
    Label1: TLabel;
    Memo1: TMemo;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

uses UDMDados;

procedure TFrmPrincipal.FormShow(Sender: TObject);
begin

  THorse.Use(HorseBasicAuthentication(
    function(const AUsername, APassword: string): Boolean
    begin
      // Here inside you can access your database and validate if username and password are valid
      Result := AUsername.Equals('admin') and APassword.Equals('admin');
    end));

  THorse.Use(Jhonson());

  Thorse.Get('/categoria', DMDados.SyncCategoria);

  Thorse.Get('/produto/categoria/:idcategoria', DMDados.SyncProduto);
  Thorse.Get('/produto/:idproduto', DMDados.SyncProdutoUnico);

  Thorse.Post('/pedido', DMDados.SyncPedido);

  THorse.Listen(9000);
end;

end.
