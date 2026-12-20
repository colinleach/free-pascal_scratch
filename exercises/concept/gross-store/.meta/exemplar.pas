unit GrossStore;

{$mode ObjFPC}{$H+}
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}

interface

uses Generics.Collections;

type
  TQuantities = specialize TDictionary<string, integer>;

function Units : TQuantities;
function NewBill : TQuantities;
function AddItem(const bill, units : TQuantities; const item, unitName : string) : boolean;
function RemoveItem(const bill, units : TQuantities; const item, unitName : string) : boolean;
function GetItem(const bill : TQuantities; const item : string; out quantity : integer) : boolean;

implementation

function Units : TQuantities;
begin
  result := TQuantities.Create;
  result.Add('quarter_of_a_dozen', 3);
  result.Add('half_of_a_dozen', 6);
  result.Add('dozen', 12);
  result.Add('small_gross', 120);
  result.Add('gross', 144);
  result.Add('great_gross', 1728);
end;

function NewBill : TQuantities;
begin
  result := TQuantities.Create;
end;

function AddItem(const bill, units : TQuantities; const item, unitName : string) : boolean;
var
  amount, current : integer;
begin
  result := units.TryGetValue(unitName, amount);
  if not result then
    exit;
  if bill.TryGetValue(item, current) then
    bill[item] := current + amount
  else
    bill.Add(item, amount);
end;

function RemoveItem(const bill, units : TQuantities; const item, unitName : string) : boolean;
var
  amount, current : integer;
begin
  result := false;
  if not bill.TryGetValue(item, current) then
    exit;
  if not units.TryGetValue(unitName, amount) then
    exit;
  if current < amount then
    exit;
  if current = amount then
    bill.Remove(item)
  else
    bill[item] := current - amount;
  result := true;
end;

function GetItem(const bill : TQuantities; const item : string; out quantity : integer) : boolean;
begin
  result := bill.TryGetValue(item, quantity);
end;

end.
