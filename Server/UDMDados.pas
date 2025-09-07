unit UDMDados;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet,
  Horse,
  Horse.BasicAuthentication,
  System.JSON,
  Horse.Jhonson,
  DataSet.Serialize;

type
  TDMDados = class(TDataModule)
    FDConnection1: TFDConnection;
    QDados: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GeraLog(vMsg: string);
    procedure SyncCategoria(Req: THorseRequest; Res: THorseResponse);
    procedure SyncProduto(Req: THorseRequest; Res: THorseResponse);
    procedure SyncProdutoUnico(Req: THorseRequest; Res: THorseResponse);
    procedure SyncPedido(Req: THorseRequest; Res: THorseResponse);
  end;

var
  DMDados: TDMDados;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UPrincipal;

{$R *.dfm}

procedure TDMDados.GeraLog(vMsg: string);
begin
        FrmPrincipal.Memo1.lines.Add(DateTimeToStr(now) + ' - ' + vMsg);
end;

procedure TDMDados.SyncCategoria(Req: THorseRequest; Res: THorseResponse);
var
  ArrayDados : TJsonArray;
begin
  // tudo que for referente a categoria
  GeraLog('Sincronizando Categoria');
  try
    QDados.Close;
    QDados.SQL.Clear;
    QDados.SQL.Add('select * from categoria order by nome');
    QDados.Open;

    ArrayDados := QDados.ToJSONArray();
    res.Send<TJSONArray>(ArrayDados);

  except on E:Exception do

    GeraLog('Erro' + E.Message);

  end;
end;


procedure TDMDados.SyncPedido(Req: THorseRequest; Res: THorseResponse);
var
  PedidoJSON, ItemJSON : TJSONObject;
  ItensArray : TJsonArray;

  vSQL : String;
  PedidoID, i : Integer;
begin
      try


      PedidoJSON := TJSONObject.ParseJSONValue(TEncoding.UTF8.getbytes(req.Body), 0)
                    as TJSONObject;

      vSQL := 'INSERT INTO PEDIDO (' +
              'NOME, ' +
              'MESA, ' +
              'FORMA_PAGAMENTO, ' +
              'ENTREGUE, ' +
              'DATA ) ' +
              'VALUES ( ' +
              ':NOME, ' +
              ':MESA, ' +
              ':FORMA_PAGAMENTO,' +
              ':ENTREGUE,' +
              ':DATA )';

      QDados.Close;
      QDados.SQL.Clear;
      QDados.SQL.Add(vSQL);
      QDados.ParamByName('NOME').value := PedidoJSON.GetValue<string>('nome');
      QDados.ParamByName('MESA').value := PedidoJSON.GetValue<string>('mesa');
      QDados.ParamByName('FORMA_PAGAMENTO').value := PedidoJSON.GetValue<string>('formapagamento');
      QDados.ParamByName('ENTREGUE').value := 'N';
      QDados.ParamByName('DATA').AsDateTIme := Now;
      QDADOS.ExecSQL;

      PedidoID := FDConnection1.GetLastAutoGenValue('');

      GeraLog('Pedido: ' + PedidoID.ToString + 'Recebido com sucesso');

      itensArray := PedidoJSON.GetValue<TJSONArray>('itens');

      for i := 0 to itensArray.Count - 1 do
      begin
        ItemJSON := itensArray.Items[i] as TJSONObject;

        vSQL := 'INSERT INTO PEDIDO_ITENS (' +
                'ID_PEDIDO,' +
                'ID_PRODUTO,' +
                'QUANTIDADE,' +
                'VL_UNITARIO) ' +
                'VALUES (' +
                ':ID_PEDIDO, ' +
                ':ID_PRODUTO, ' +
                ':QUANTIDADE,' +
                ':VL_UNITARIO)' ;

      QDados.Close;
      QDados.SQL.Clear;
      QDados.SQL.Add(vSQL);
      QDados.ParamByName('ID_PEDIDO').value := PedidoID;
      QDados.ParamByName('ID_PRODUTO').value := ItemJSON.GetValue<integer>('idproduto');
      QDados.ParamByName('QUANTIDADE').value := ItemJSON.GetValue<integer>('quantidade');
      QDados.ParamByName('VL_UNITARIO').value := ItemJSON.GetValue<double>('valor');
      QDados.ExecSQL;

      end;

      PedidoJSON.Free;
      except on E:Exception do
        GeraLog('Erro ao receber o pedido: ' + E.Message);
      end;
end;

procedure TDMDados.SyncProduto(Req: THorseRequest; Res: THorseResponse);
  var
  ArrayDados : TJsonArray;
  vIdCategoria : String;
begin

      vIdCategoria := req.Params.Field('idcategoria').AsString;

     GeraLog('Sincronizando Produto');
  try
    QDados.Close;
    QDados.SQL.Clear;
    QDados.SQL.Add('select * from produto ');
    QDados.SQL.Add(' where ID_Categoria = :idcategoria ');
    QDados.SQL.Add(' order by nome ');
    QDados.ParamByName('idcategoria').value := vIdCategoria;
    QDados.Open;

    ArrayDados := QDados.ToJSONArray();
    res.Send<TJSONArray>(ArrayDados);

  except on E:Exception do

    GeraLog('Erro' + E.Message);

  end;
end;

procedure TDMDados.SyncProdutoUnico(Req: THorseRequest; Res: THorseResponse);
var
  ArrayDados : TJsonArray;
  vIdProduto : String;
begin

      vIdProduto := req.Params.Field('idproduto').AsString;

     GeraLog('Sincronizando Produto' + vIdProduto);
  try
    QDados.Close;
    QDados.SQL.Clear;
    QDados.SQL.Add('select p.id_produto, ');
    QDados.SQL.Add('       p.nome, ');
    QDados.SQL.Add('       c.nome descricao_categoria, ');
    QDados.SQL.Add('       p.nome descricao_produto, ');
    QDados.SQL.Add('       p.valor, ');
    QDados.SQL.Add('       p.id_categoria ');
    QDados.SQL.Add('from produto p join categoria c on p.id_categoria = c.id_categoria ');
    QDados.SQL.Add(' where p.id_produto = :idproduto ');
    QDados.ParamByName('idproduto').value := vIdProduto;
    QDados.Open;

    ArrayDados := QDados.ToJSONArray();
    res.Send<TJSONArray>(ArrayDados);

  except on E:Exception do

    GeraLog('Erro' + E.Message);

  end;
end;

end.
