unit TreasureChest;

{$mode ObjFPC}{$H+}
// Generics.Collections gives notes, hints and warnings about its own code,
// which the track's settings make compile errors: this line turns them off.
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}

interface

uses Generics.Collections;

type
  generic TTreasureChest<T> = class
  public
    type
      TTreasures = specialize TList<T>;
  private
    FPassword : string;
    FTreasure : T;
  public
    constructor Create(const password : string; const treasure : T);
    function GetTreasure(const attempt : string; out treasure : T) : boolean;
    function SwapTreasure(const attempt : string; var treasure : T) : boolean;
    function Copies(const attempt : string; const count : integer) : TTreasures;
  end;

implementation

constructor TTreasureChest.Create(const password : string; const treasure : T);
begin
  inherited Create;
  FPassword := password;
  FTreasure := treasure;
end;

function TTreasureChest.GetTreasure(const attempt : string; out treasure : T) : boolean;
begin
  result := attempt = FPassword;
  if result then
    treasure := FTreasure
  else
    treasure := Default(T);
end;

function TTreasureChest.SwapTreasure(const attempt : string; var treasure : T) : boolean;
var
  old : T;
begin
  result := attempt = FPassword;
  if result then
  begin
    old := FTreasure;
    FTreasure := treasure;
    treasure := old;
  end;
end;

function TTreasureChest.Copies(const attempt : string; const count : integer) : TTreasures;
var
  i : integer;
begin
  result := TTreasures.Create;
  if attempt = FPassword then
    for i := 1 to count do
      result.Add(FTreasure);
end;

end.
