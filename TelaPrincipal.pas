unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmTelaPrincipal = class(TForm)
    lblResultado: TLabel;
    edtResultado: TEdit;
    btnNumero1: TButton;
    btnNumero2: TButton;
    btnNumero3: TButton;
    ButtonDividir: TButton;
    btnNumero4: TButton;
    btnNumero5: TButton;
    btnNumero6: TButton;
    btnMultiplicar: TButton;
    btnNumero7: TButton;
    btnNumero8: TButton;
    btnNumero9: TButton;
    btnSubtrair: TButton;
    btnNumero0: TButton;
    btnPonto: TButton;
    btnResultado: TButton;
    btnSomar: TButton;
    btnLimpar: TButton;

    procedure botaoNumeroClick(Sender: TObject);
    procedure btnPontoClick(Sender: TObject);
    procedure btnLimparClick(Sender: Tobject);
    procedure botaoExpressaoClick(Sender: TObject);
    procedure btnResultadoClick(Sender: TObject);

  private
    FNumero: double;
    FExpressao: char;

    procedure PreencherNumeroCalculo(pNumero: string);
    procedure LimparTudo;
    procedure Limpar;
    procedure Calcular;
    procedure PreencherLabelCalculo;
    procedure PreencherExpressaoCalculo(pExpressao: string);
    function obterResultado: double;
    function Somar: double;
    function Subtrair: double;
    function Multiplicar: double;
    function Dividir: double;
    procedure CalcularResultado;

  public

  end;

var
  frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

  procedure TfrmTelaPrincipal.PreencherNumeroCalculo(pNumero: string);
  begin
    edtResultado.Text := edtResultado.Text + pNumero;
  end;

  procedure TfrmTelaPrincipal.botaoNumeroClick(Sender: TObject);
  begin
    PreencherNumeroCalculo(TButton(Sender).Caption);
  end;

  procedure TfrmTelaPrincipal.btnPontoClick(Sender: TObject);
  begin
    if Pos(',', edtResultado.Text) = 0 then
      PreencherNumeroCalculo(btnPonto.Caption);
  end;

  procedure TfrmTelaPrincipal.LimparTudo;
  begin
    edtResultado.Clear;
    lblResultado.Caption := '0';
    FNumero := 0;
    FExpressao := #0;
  end;

  procedure TfrmTelaPrincipal.btnLimparClick(Sender: TObject);
  begin
    LimparTudo;
  end;

  function TfrmTelaPrincipal.obterResultado: Double;
  begin
    Result := StrToFloatDef(edtResultado.Text, 0);
  end;

  procedure TfrmTelaPrincipal.Calcular;
  begin
    case FExpressao of
      '+': FNumero := Somar;
      '-': FNumero := Subtrair;
      'X': FNumero := Multiplicar;
      '/': FNumero := Dividir;
    end;
    edtResultado.Text := FNumero.ToString;
  end;

  function TfrmTelaPrincipal.Somar: Double;
  begin
    Result := FNumero + obterResultado;
  end;

  function TfrmTelaPrincipal.Subtrair: Double;
  begin
    Result := FNumero - obterResultado;
  end;

  function TfrmTelaPrincipal.Multiplicar: Double;
  begin
    Result := FNumero * obterResultado;
  end;

  function TfrmTelaPrincipal.Dividir: Double;
  begin
    var LNumeroResultado: double;
    LNumeroResultado := obterResultado;

    if LNumeroResultado = 0 then
    begin
      ShowMessage('Erro: Divisão por zero');
      Exit;
    end
    else
      Result := FNumero / LNumeroResultado;

  end;

  procedure TfrmTelaPrincipal.PreencherLabelCalculo;
  begin
    lblResultado.Caption := FNumero.ToString + FExpressao;
  end;

  procedure TfrmTelaPrincipal.PreencherExpressaoCalculo(pExpressao: string);
  begin
    if (FNumero <> 0) then
      Calcular;

    FExpressao := pExpressao[1];
    FNumero := obterResultado;

    PreencherLabelCalculo;
    Limpar;
  end;

  procedure TfrmTelaPrincipal.botaoExpressaoClick(Sender: TObject);
  begin
    PreencherExpressaoCalculo(TButton(Sender).Caption);
  end;

  procedure TfrmTelaPrincipal.CalcularResultado;
  begin
    Calcular;
    FNumero := 0;
    FExpressao := #0;
    PreencherLabelCalculo;
  end;

  procedure TfrmTelaPrincipal.btnResultadoClick(Sender: TObject);
  begin
    CalcularResultado;
  end;

  procedure TfrmTelaPrincipal.Limpar;
  begin
    edtResultado.Clear;
  end;

end.
