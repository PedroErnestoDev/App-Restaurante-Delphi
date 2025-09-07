program Project1;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit2 in 'Unit2.pas' {Form2},
  UFrameCategoria in 'UFrameCategoria.pas' {FrameCategoria: TFrame},
  UFrameProdutos in 'UFrameProdutos.pas' {FrameProduto: TFrame},
  UFameCarrinho in 'UFameCarrinho.pas' {FrameCarrinho: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
