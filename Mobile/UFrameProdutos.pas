unit UFrameProdutos;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.Controls.Presentation;

type
  TFrameProduto = class(TFrame)
    Layout1: TLayout;
    Rectangle1: TRectangle;
    Layout2: TLayout;
    btnEscolher: TRectangle;
    Image2: TImage;
    Label1: TLabel;
    labelNomeProduto: TLabel;
    LabelPrecoProduto: TLabel;
    LabelDescricao: TLabel;
    procedure btnEscolherClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.fmx}

uses Unit2;

procedure TFrameProduto.btnEscolherClick(Sender: TObject);

var
  vIdProduto : string;

begin
  Form2.LabelQtd.TagString := 'Inserir';

  vIdProduto := btnEscolher.TagString;

  Form2.AtualizaProdutosUnico(vIdProduto);
end;

end.
