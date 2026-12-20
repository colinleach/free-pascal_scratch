unit WeighingMachine;

{$mode ObjFPC}{$H+}

interface

type
  TWeighingMachine = class
  private
    // Add the fields here, before the methods
    function GetPrecision : integer;
    function GetWeight : double;
    procedure SetWeight(const value : double);
    function GetTareAdjustment : double;
    procedure SetTareAdjustment(const value : double);
    function GetDisplayWeight : string;
  public
    constructor Create(const precision : integer);
    property Precision : integer read GetPrecision;
    property Weight : double read GetWeight write SetWeight;
    property TareAdjustment : double read GetTareAdjustment write SetTareAdjustment;
    property DisplayWeight : string read GetDisplayWeight;
  end;

implementation

uses SysUtils;

constructor TWeighingMachine.Create(const precision : integer);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if precision = 0 then;
end;

function TWeighingMachine.GetPrecision : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

function TWeighingMachine.GetWeight : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

procedure TWeighingMachine.SetWeight(const value : double);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if value = 0 then;
end;

function TWeighingMachine.GetTareAdjustment : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

procedure TWeighingMachine.SetTareAdjustment(const value : double);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if value = 0 then;
end;

function TWeighingMachine.GetDisplayWeight : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := '';
end;

end.
