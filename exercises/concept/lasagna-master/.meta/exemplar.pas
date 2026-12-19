unit LasagnaMaster;

{$mode ObjFPC}{$H+}

interface

function PreparationTime(const layers : array of string; const averageTime : integer) : integer;
procedure Quantities(const layers : array of string; out noodles : integer; out sauce : double);
procedure AddSecretIngredient(const friendsList : array of string; var myList : array of string);
procedure ScaleRecipe(const amounts : array of double; const portions : integer; out scaled : array of double);
procedure PlanLasagna(const layers : array of string; out prepTime, noodles : integer; out sauce : double);

implementation

const
  NoodlesPerLayer = 50;
  SaucePerLayer = 0.2;
  DefaultAverageTime = 2;

function PreparationTime(const layers : array of string; const averageTime : integer) : integer;
begin
  result := Length(layers) * averageTime;
end;

procedure Quantities(const layers : array of string; out noodles : integer; out sauce : double);
var
  layer : string;
begin
  noodles := 0;
  sauce := 0;
  for layer in layers do
    if layer = 'noodles' then
      noodles := noodles + NoodlesPerLayer
    else if layer = 'sauce' then
      sauce := sauce + SaucePerLayer;
end;

procedure AddSecretIngredient(const friendsList : array of string; var myList : array of string);
begin
  myList[High(myList)] := friendsList[High(friendsList)];
end;

procedure ScaleRecipe(const amounts : array of double; const portions : integer; out scaled : array of double);
var
  i : integer;
begin
  for i := 0 to High(amounts) do
    scaled[i] := amounts[i] * portions / 2;
end;

procedure PlanLasagna(const layers : array of string; out prepTime, noodles : integer; out sauce : double);
begin
  prepTime := PreparationTime(layers, DefaultAverageTime);
  Quantities(layers, noodles, sauce);
end;

end.
