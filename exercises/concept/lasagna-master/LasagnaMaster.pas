unit LasagnaMaster;

{$mode ObjFPC}{$H+}

interface

function PreparationTime(const layers : array of string; const averageTime : integer) : integer;
procedure Quantities(const layers : array of string; out noodles : integer; out sauce : double);
procedure AddSecretIngredient(const friendsList : array of string; var myList : array of string);
procedure ScaleRecipe(const amounts : array of double; const portions : integer; out scaled : array of double);
procedure PlanLasagna(const layers : array of string; out prepTime, noodles : integer; out sauce : double);

implementation

uses SysUtils;

function PreparationTime(const layers : array of string; const averageTime : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(layers) + averageTime;
end;

procedure Quantities(const layers : array of string; out noodles : integer; out sauce : double);
begin
  raise ENotImplemented.Create('Please implement your solution.'); noodles := Length(layers); sauce := noodles;
end;

procedure AddSecretIngredient(const friendsList : array of string; var myList : array of string);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if Length(friendsList) > Length(myList) then exit;
end;

procedure ScaleRecipe(const amounts : array of double; const portions : integer; out scaled : array of double);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if Length(scaled) > 0 then scaled[0] := Length(amounts) * portions;
end;

procedure PlanLasagna(const layers : array of string; out prepTime, noodles : integer; out sauce : double);
begin
  raise ENotImplemented.Create('Please implement your solution.'); prepTime := Length(layers); noodles := prepTime; sauce := noodles;
end;

end.
