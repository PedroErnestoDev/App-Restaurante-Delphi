unit UFameCarrinho;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.Objects, FMX.Layouts, UFrameProdutos;

type
  TFrameCarrinho = class(TFrame)
    Layout1: TLayout;
    Rectangle1: TRectangle;
    Layout2: TLayout;
    labelNomeProduto: TLabel;
    LabelPrecoProduto: TLabel;
    LabelQtd: TLabel;
    RecAlterar: TRectangle;
    RecExcluir: TRectangle;
    Label1: TLabel;
    Label2: TLabel;
    LabelValorTotal: TLabel;
    procedure RecAlterarClick(Sender: TObject);
    procedure RecExcluirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.fmx}

uses Unit2;

procedure TFrameCarrinho.RecAlterarClick(Sender: TObject);
begin
  Form2.AlterarCarrinho(RecAlterar.TagString);
end;

procedure TFrameCarrinho.RecExcluirClick(Sender: TObject);
begin
  Form2.DeletarCarrinho(RecExcluir.TagString);
end;

end.
