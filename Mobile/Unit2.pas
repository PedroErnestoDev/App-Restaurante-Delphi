unit Unit2;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.TabControl, FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts,
  REST.Types, REST.Client, REST.Authenticator.Basic, Data.Bind.Components,
  Data.Bind.ObjectScope, System.JSON, System.Actions, FMX.ActnList,
  Data.Cloud.CloudAPI, Data.Cloud.AzureAPI, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FMX.Media, FMX.Edit, FMX.ListBox;

type
  TForm2 = class(TForm)
    TabControl1: TTabControl;
    TabLogin: TTabItem;
    TabCategoria: TTabItem;
    TabProdutos: TTabItem;
    TabEscolha: TTabItem;
    TabCarrinho: TTabItem;
    Rectangle1: TRectangle;
    Layout1: TLayout;
    Image1: TImage;
    Layout2: TLayout;
    Rectangle2: TRectangle;
    Label1: TLabel;
    Rectangle3: TRectangle;
    Layout3: TLayout;
    Rectangle4: TRectangle;
    Layout4: TLayout;
    Image2: TImage;
    Label2: TLabel;
    Rectangle5: TRectangle;
    Rectangle6: TRectangle;
    Layout6: TLayout;
    Label4: TLabel;
    VertCategoria: TVertScrollBox;
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    HTTPBasicAuthenticator1: THTTPBasicAuthenticator;
    VertProduto: TVertScrollBox;
    ActionList1: TActionList;
    MudaAba: TChangeTabAction;
    Rectangle7: TRectangle;
    Label3: TLabel;
    AzureConnectionInfo1: TAzureConnectionInfo;
    Rectangle8: TRectangle;
    RecAddCarrinho: TRectangle;
    Label6: TLabel;
    Rectangle9: TRectangle;
    Rectangle10: TRectangle;
    Rectangle11: TRectangle;
    Rectangle12: TRectangle;
    LabelNomeProdutoCarrinho: TLabel;
    LabelDescricaoProdutoCarrinho: TLabel;
    labelValor: TLabel;
    LabelQtd: TLabel;
    Image5: TImage;
    Image6: TImage;
    MemPedido: TFDMemTable;
    MediaPlayer1: TMediaPlayer;
    Layout8: TLayout;
    Image7: TImage;
    LabelCarrinhoCategoria: TLabel;
    Rectangle13: TRectangle;
    Layout7: TLayout;
    BTVoltarCarrinho: TImage;
    Label7: TLabel;
    VertCarrinho: TVertScrollBox;
    ConfirmarPedido: TRectangle;
    Label8: TLabel;
    Layout9: TLayout;
    Image9: TImage;
    LabelCarrinhoProduto: TLabel;
    TabFinalizacao: TTabItem;
    VertScrollBox1: TVertScrollBox;
    Rectangle14: TRectangle;
    Label5: TLabel;
    Layout10: TLayout;
    Label9: TLabel;
    EditNome: TEdit;
    Label11: TLabel;
    EditMesa: TEdit;
    Rectangle15: TRectangle;
    Layout11: TLayout;
    Label10: TLabel;
    ImageCarrinho: TImage;
    Label12: TLabel;
    ComboBoxFormaPagameto: TComboBox;
    ImageVoltarEscolha: TImage;
    ImageVoltarFinalizacao: TImage;
    ImageVoltarProdutos: TImage;
    procedure Rectangle2Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Image6Click(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure RecAddCarrinhoClick(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure ConfirmarPedidoClick(Sender: TObject);
    procedure ImageVoltarProdutosClick(Sender: TObject);
    procedure ImageVoltarEscolhaClick(Sender: TObject);
    procedure TabFinalizacaoClick(Sender: TObject);
    procedure ImageVoltarFinalizacaoClick(Sender: TObject);
    procedure Rectangle14Click(Sender: TObject);
  private
    { Private declarations }
    procedure ConfiguraComponente(vRota: string);
    procedure AtualizaCategoria;
    function FormataValor(vValorProduto: string): string;
    procedure AtualizaCarrinho;
    function FormataNumero(vNumero: String): Real;
    procedure EnviarPedido;

  public
    { Public declarations }
    procedure AtualizaProdutos(vIdCategoria : string);
    procedure AtualizaProdutosUnico(vIdProduto : string);
    procedure AlterarCarrinho(vIdProduto: string);
    procedure DeletarCarrinho(vIdProduto: string);

  end;

var
  Form2: TForm2;

implementation

{$R *.fmx}

uses UFrameCategoria, UFrameProdutos, UFameCarrinho;

procedure TForm2.AlterarCarrinho(vIdProduto: string);
begin
    LabelQtd.TagString := 'Alterar';

    AtualizaProdutosUnico(vIdProduto);
end;

procedure TForm2.AtualizaCarrinho;
var i, Qdte_Itens : integer;
    Frame : TFrameCarrinho;
    vl_produto, vl_total_Produto: real;

begin

  VertCarrinho.BeginUpdate;

  for i := VertCarrinho.Content.ChildrenCount - 1 downto 0 do
    if VertCarrinho.Content.Children[i] is TFrame then
      TFrame(VertCarrinho.Content.Children[i]).DisposeOf;

    Qdte_Itens := 0;

    if MemPedido.IsEmpty then
      ImageCarrinho.Visible := true
    else
      ImageCarrinho.Visible := false;


  MemPedido.First;

  while not MemPedido.Eof do
  begin
    Frame := TFrameCarrinho.Create(nil);

    Qdte_Itens := Qdte_Itens + MemPedido.FieldByName('QUANTIDADE').AsString.ToInteger;

    vl_produto := FormataNumero(MemPedido.FieldByName('VALOR_UNITARIO').AsString);

    vl_total_Produto := vl_produto * MemPedido.FieldByName('QUANTIDADE').AsInteger;

    Frame.labelNomeProduto.Text := MemPedido.FieldByName('NOME').AsString;
    Frame.labelPrecoProduto.Text := MemPedido.FieldByName('VALOR_UNITARIO').AsString;
    Frame.LabelQtd.Text := MemPedido.FieldByName('QUANTIDADE').AsString;

    Frame.LabelValorTotal.Text := FormataValor(FloatToStr(vl_total_Produto));

    Frame.RecExcluir.TagString := MemPedido.FieldByName('ID_PRODUTO').AsString;
    Frame.RecAlterar.TagString := MemPedido.FieldByName('ID_PRODUTO').AsString;

    Frame.Align := TAlignLayout.Top;

    VertCarrinho.AddObject(frame);

    MemPedido.Next;
  end;

    LabelCarrinhoProduto.Text := Qdte_Itens.ToString;
    LabelCarrinhoCategoria.Text := Qdte_Itens.ToString;

   VertCarrinho.EndUpdate;



end;


procedure TForm2.AtualizaCategoria;
var i : integer;
    Frame : TFrameCategoria;

    Json : string;
    arrayDados : TJsonArray;
begin
  ConfiguraComponente('categoria');
  RESTRequest1.Method := rmGet;

  RestRequest1.Execute;

  if not RestRequest1.Response.StatusCode = 200 then
    Exit;


  VertCategoria.BeginUpdate;

  for i := VertCategoria.Content.ChildrenCount - 1 downto 0 do
    if VertCategoria.Content.Children[i] is TFrame then
      TFrame(VertCategoria.Content.Children[i]).DisposeOf;

  json := RestRequest1.Response.JSONValue.ToString;

  ArrayDados := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(json), 0)
    as TJSONArray;

  for i := 0 to ArrayDados.Size - 1 do
   begin
    Frame := TFrameCategoria.Create(nil);

    Frame.LabelDescricao.Text  := ArrayDados.Get(i).GetValue<string>('nome', '');
    Frame.btnAvancar.TagString := ArrayDados.Get(i).GetValue<string>('idCategoria', '');

    Frame.Align := TAlignLayout.Top;

    VertCategoria.AddObject(Frame);


   end;

   VertCategoria.EndUpdate;



end;

procedure TForm2.AtualizaProdutos(vIdCategoria : string);
var i : integer;
    Frame : TFrameProduto;

    Json : string;
    arrayDados : TJsonArray;
begin
     ConfiguraComponente('produto/categoria/' + vIdCategoria);
     RESTRequest1.Method := rmGet;

  RestRequest1.Execute;

  if not RestRequest1.Response.StatusCode = 200 then
    Exit;


  VertProduto.BeginUpdate;

  for i := VertProduto.Content.ChildrenCount - 1 downto 0 do
    if VertProduto.Content.Children[i] is TFrame then
      TFrame(VertProduto.Content.Children[i]).DisposeOf;

  json := RestRequest1.Response.JSONValue.ToString;

  ArrayDados := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(json), 0)
    as TJSONArray;

  for i := 0 to ArrayDados.Size - 1 do
   begin
    Frame := TFrameProduto.Create(nil);

    Frame.labelNomeProduto.Text  := ArrayDados.Get(i).GetValue<string>('nome', '');
    Frame.LabelPrecoProduto.Text  := ArrayDados.Get(i).GetValue<string>('valor', '');
    Frame.LabelDescricao.Text  := ArrayDados.Get(i).GetValue<string>('descricao', '');

    Frame.btnEscolher.TagString := ArrayDados.Get(i).GetValue<string>('idProduto', '');

    Frame.Align := TAlignLayout.Top;

    VertProduto.AddObject(Frame);


   end;

   VertProduto.EndUpdate;

   MudaAba.tab := TabProdutos;
   MudaAba.ExecuteTarget(Self);
end;

procedure TForm2.AtualizaProdutosUnico(vIdProduto: string);
var i : integer;

    Json : string;
    arrayDados : TJsonArray;
begin
     ConfiguraComponente('produto/' + vIdProduto);
     RESTRequest1.Method := rmGet;

  RestRequest1.Execute;

  if not RestRequest1.Response.StatusCode = 200 then
    Exit;

  json := RestRequest1.Response.JSONValue.ToString;

  ArrayDados := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(json), 0)
    as TJSONArray;

  for i := 0 to ArrayDados.Size - 1 do
   begin

    LabelNomeProdutoCarrinho.Text  := ArrayDados.Get(i).GetValue<string>('nome', '');
    labelValor.Text  := FormataValor(ArrayDados.Get(i).GetValue<string>('valor', ''));
    LabelDescricaoProdutoCarrinho.Text  := ArrayDados.Get(i).GetValue<string>('descricao', '');
    labelValor.TagString := ArrayDados.Get(i).GetValue<string>('valor', '');
    RecAddCarrinho.TagString := ArrayDados.Get(i).GetValue<string>('idProduto', '');

   end;

   if LabelQtd.TagString = 'Alterar' then
   begin
     MemPedido.Locate('ID_PRODUTO', vIdProduto, []);
     LabelQtd.Text := MemPedido.FieldByName('QUANTIDADE').AsString;
   end
   else
   LabelQtd.Text := '0';

   MudaAba.tab := TabEscolha;
   MudaAba.ExecuteTarget(Self);

end;
procedure TForm2.ConfiguraComponente(vRota: string);
var
  UrlServidor: string;
begin
  HTTPBasicAuthenticator1.Username := 'admin';
  HTTPBasicAuthenticator1.Password := 'admin';

  UrlServidor := 'http://localhost:9000/' + vRota;

  RESTClient1.baseURL := UrlServidor;

  RestRequest1.Body.ClearBody;
  RestRequest1.Params.Clear;
end;

procedure TForm2.ConfirmarPedidoClick(Sender: TObject);
begin
  if MemPedido.IsEmpty then
  begin
    Showmessage('Carrinho esta vazio');
    exit;
  end;


  MudaAba.Tab := TabFinalizacao;
  MudaAba.ExecuteTarget(self);
end;

procedure TForm2.DeletarCarrinho(vIdProduto: string);
begin
  MessageDlg('Deseja excluiro item?', System.UITypes.TMsgDlgType.mtInformation, [System.UITypes.TMsgDlgBtn.mbYes, System.UITypes.TMsgDlgBtn.mbNo], 0,
  procedure(const AResult: TmodalResult)
  begin
    case Aresult of
    mrYes:
    begin
      if MemPedido.Locate('ID_PRODUTO', vIdProduto, []) then
        begin
          MemPedido.Delete;
          AtualizaCarrinho;
        end;
    end;
    end;
end);
end;
procedure TForm2.EnviarPedido;
var
  PedidoJSON, itemJSON: TJSONObject;
  ItensArray: TJSONArray;
begin
  PedidoJSON := TJSONObject.Create;

  try
      PedidoJSON.AddPair('nome', EditNome.Text);
      PedidoJSON.AddPair('mesa', EditMesa.Text);
      PedidoJSON.AddPair('formapagamento', ComboBoxFormaPagameto.Selected.Text);

      //Inicializar o array dos itens

      itensArray := TJsonArray.Create;

      // loop nos itens do pedido (carrinho de compras)

      MemPedido.First;

      while not MemPedido.Eof do
      begin

        itemJSON := TJSONObject.Create;

        itemJSON.AddPair('idproduto', MemPedido.FieldByName('ID_PRODUTO').AsInteger);
        itemJSON.AddPair('quantidade', MemPedido.FieldByName('QUANTIDADE').AsInteger);
        itemJSON.AddPair('valor', FormataNumero(MemPedido.FieldByName('VALOR_UNITARIO').AsString));

        itensArray.AddElement(itemJSON);

        MemPedido.Next;
      end;

      PedidoJSON.AddPair('itens', itensArray);

      ConfiguraComponente('pedido');
      RESTRequest1.Method := rmPost;

      RESTRequest1.Body.Add(PedidoJSON.ToString, ContentTypeFromString('application/json'));

      RESTRequest1.Execute;

      if REstRequest1.Response.StatusCode = 200 then
      begin
        MemPedido.EmptyDataSet;
        EditNome.Text := '';
        EditMesa.Text := '';

        AtualizaCarrinho;

        MudaAba.Tab := TabCategoria;
        MudaAba.ExecuteTarget(Self);
      end;
  finally
      PedidoJSON.Free;
  end;


end;

function TForm2.FormataNumero(vNumero: String): Real;
var
  vRetorno : Real;
begin
     try
       vNumero := StringReplace(vNumero, '.', ',', []);
       vRetorno := StrToFloat(vNumero);
       Result := vRetorno;
     finally

     end;
end;

function TForm2.FormataValor(vValorProduto: string): string;
  var
    Valor : Double;
begin

    vValorProduto := StringReplace(vValorProduto, ',', '.', []);

    if tryStrToFloat(vValorProduto, Valor, TFormatSettings.Create('en-US')) then

      Result := 'R$' + FormatFloat('#.##0.00', valor)

      else
        Result := 'Valor Invalido';

end;

procedure TForm2.FormShow(Sender: TObject);
begin
  TabControl1.TabPosition := TTabPosition.None;
  TabControl1.ActiveTab := TabLogin;

  MemPedido.Close;
  MemPedido.Open;
end;

procedure TForm2.Image2Click(Sender: TObject);
begin
  MudaAba.Tab := TabLogin;
  MudaAba.ExecuteTarget(self);
end;

procedure TForm2.Image4Click(Sender: TObject);
begin
      mudaAba.Tab := TabCarrinho;

      MudaAba.ExecuteTarget(self);

      if BTVoltarCarrinho.TagString = 'Categoria' then
      MudaAba.Tab := TabCategoria

      else
      mudaAba.Tab := TabProdutos;

      MudaAba.ExecuteTarget(self);
end;

procedure TForm2.Image5Click(Sender: TObject);
var
  unidadeAnterior : string;

  unidadeNova : Integer;

begin
  unidadeAnterior := LabelQtd.Text;
   if (unidadeAnterior.ToInteger = 0)then
   begin
     exit  ;
   end;

  unidadeNova :=  unidadeAnterior.ToInteger - 1;

  LabelQtd.Text := '0' + unidadeNova.toString;

  if (unidadeNova > 9) then
  begin
      LabelQtd.Text := unidadeNova.toString;
  end;
end;

procedure TForm2.Image6Click(Sender: TObject);
var
  unidadeAnterior : string;

  unidadeNova : Integer;
begin
  unidadeAnterior := LabelQtd.Text;

  unidadeNova :=  unidadeAnterior.ToInteger + 1;

  LabelQtd.Text := '0' + unidadeNova.toString;

  if (unidadeNova > 9) then
  begin
      LabelQtd.Text := unidadeNova.toString;
  end;


end;

procedure TForm2.Image7Click(Sender: TObject);
begin
  MudaAba.tab := TabCarrinho;
  MudaAba.ExecuteTarget(self);

  BTVoltarCarrinho.tagString := 'Categoria';
end;

procedure TForm2.Image9Click(Sender: TObject);
begin
  MudaAba.tab := TabCarrinho;
  MudaAba.ExecuteTarget(self);

  BTVoltarCarrinho.tagString := 'Produto';
end;

procedure TForm2.ImageVoltarEscolhaClick(Sender: TObject);
begin
       MudaAba.tab := TabProdutos;
      MudaAba.ExecuteTarget(self);
end;

procedure TForm2.ImageVoltarFinalizacaoClick(Sender: TObject);
begin
      MudaAba.tab := TabCarrinho;
      MudaAba.ExecuteTarget(self);
end;

procedure TForm2.ImageVoltarProdutosClick(Sender: TObject);
begin
      MudaAba.tab := TabCategoria;
      MudaAba.ExecuteTarget(self);
end;

procedure TForm2.RecAddCarrinhoClick(Sender: TObject);

begin

  if StrToFloat(LabelQtd.text) <= 0 then
  begin
    showMessage('A Quantidade deve ser maior que 0');
    Exit;
  end;

  if MemPedido.Locate('ID_PRODUTO', RecAddCarrinho.TagString, []) then
  begin
    MemPedido.Edit;

    if LabelQtd.TagString = 'Alterar' then
    MemPedido.FieldByName('QUANTIDADE').Value := LabelQtd.Text

    else
    MemPedido.FieldByName('QUANTIDADE').Value       := MemPedido.FieldByName('QUANTIDADE').Value +
                                                       strToInt(LabelQtd.Text);
  end
  else
  begin
        MemPedido.Insert;
        MemPedido.FieldByName('QUANTIDADE').Value := LabelQtd.Text;
  end;

  MemPedido.FieldByName('ID_PRODUTO').Value       := RecAddCarrinho.TagString;
  MemPedido.FieldByName('NOME').Value             := LabelNomeProdutoCarrinho.Text;
  MemPedido.FieldByName('VALOR_UNITARIO').Value   := labelValor.TagString;
  MemPedido.Post;

  AtualizaCarrinho;
  MudaAba.tab := TabCarrinho;
  MudaAba.ExecuteTarget(Self);
end;

procedure TForm2.Rectangle14Click(Sender: TObject);
begin
  if Trim(EditNome.Text)= '' then
  begin
    showMessage('Informe o nome');
    exit;
  end;

  if Trim(ComboBoxFormaPagameto.selected.Text) = '' then
  begin
    showMessage('Informe a forma de pagamento');
    exit;
  end;

  EnviarPedido;
end;

procedure TForm2.Rectangle2Click(Sender: TObject);
begin
  AtualizaCategoria;
  MudaAba.tab := TabCategoria;
  MudaAba.ExecuteTarget(Self);
end;

procedure TForm2.TabFinalizacaoClick(Sender: TObject);
begin
      MudaAba.tab := TabCarrinho;
      MudaAba.ExecuteTarget(self);
end;

end.
