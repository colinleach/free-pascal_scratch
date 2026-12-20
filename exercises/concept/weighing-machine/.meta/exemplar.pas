unit WeighingMachine;

{$mode ObjFPC}{$H+}

interface

type
  TWeighingMachine = class
  private
    FPrecision : integer;
    FWeight : double;
    FTareAdjustment : double;
    procedure SetWeight(const value : double);
    function GetDisplayWeight : string;
  public
    constructor Create(const precision : integer);
    property Precision : integer read FPrecision;
    property Weight : double read FWeight write SetWeight;
    property TareAdjustment : double read FTareAdjustment write FTareAdjustment;
    property DisplayWeight : string read GetDisplayWeight;
  end;

implementation

uses SysUtils;

constructor TWeighingMachine.Create(const precision : integer);
begin
  inherited Create;
  FPrecision := precision;
  FTareAdjustment := 5.0;
end;

procedure TWeighingMachine.SetWeight(const value : double);
begin
  if value < 0 then
    raise EArgumentOutOfRangeException.Create('Weight cannot be negative');
  FWeight := value;
end;

function TWeighingMachine.GetDisplayWeight : string;
begin
  result := Format('%.*f kg', [FPrecision, FWeight - FTareAdjustment]);
end;

end.
