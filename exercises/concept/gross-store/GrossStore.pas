unit GrossStore;

{$mode ObjFPC}{$H+}
// Generics.Collections gives notes, hints and warnings about its own code,
// which the track's settings make compile errors: this line turns them off.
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

uses SysUtils;

function Units : TQuantities;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := nil;
end;

function NewBill : TQuantities;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := nil;
end;

function AddItem(const bill, units : TQuantities; const item, unitName : string) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := (bill = units) and (item = unitName);
end;

function RemoveItem(const bill, units : TQuantities; const item, unitName : string) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := (bill = units) and (item = unitName);
end;

function GetItem(const bill : TQuantities; const item : string; out quantity : integer) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); quantity := 0; result := (bill = nil) and (item = '');
end;

end.
