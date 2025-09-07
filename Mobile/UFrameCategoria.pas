unit UFrameCategoria;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.Objects, FMX.Layouts;

type
  TFrameCategoria = class(TFrame)
    Layout1: TLayout;
    Rectangle1: TRectangle;
    LabelDescricao: TLabel;
    btnAvancar: TImage;
    procedure btnAvancarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.fmx}

uses Unit2;

procedure TFrameCategoria.btnAvancarClick(Sender: TObject);
begin
   Form2.AtualizaProdutos(BtnAvancar.TagString);
end;

end.
