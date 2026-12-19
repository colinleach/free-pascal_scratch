unit HyperiaForex;

{$mode ObjFPC}{$H+}

interface

type
  TCurrency = (curHD, curUSD);

  TCurrencyAmount = record
    cents : integer;
    currency : TCurrency;
  end;

operator = (const a, b : TCurrencyAmount) : boolean;
operator < (const a, b : TCurrencyAmount) : boolean;
operator > (const a, b : TCurrencyAmount) : boolean;
operator + (const a, b : TCurrencyAmount) : TCurrencyAmount;
operator - (const a, b : TCurrencyAmount) : TCurrencyAmount;
operator * (const amount : TCurrencyAmount; const factor : double) : TCurrencyAmount;
operator * (const factor : double; const amount : TCurrencyAmount) : TCurrencyAmount;
operator := (const amount : TCurrencyAmount) : double;
function CanAfford(const budget, price : TCurrencyAmount) : boolean;

implementation

uses SysUtils;

operator = (const a, b : TCurrencyAmount) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := a.cents = b.cents;
end;

operator < (const a, b : TCurrencyAmount) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := a.cents = b.cents;
end;

operator > (const a, b : TCurrencyAmount) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := a.cents = b.cents;
end;

operator + (const a, b : TCurrencyAmount) : TCurrencyAmount;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result.cents := a.cents * b.cents;
end;

operator - (const a, b : TCurrencyAmount) : TCurrencyAmount;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result.cents := a.cents * b.cents;
end;

operator * (const amount : TCurrencyAmount; const factor : double) : TCurrencyAmount;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result.cents := Trunc(amount.cents + factor);
end;

operator * (const factor : double; const amount : TCurrencyAmount) : TCurrencyAmount;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result.cents := Trunc(amount.cents + factor);
end;

operator := (const amount : TCurrencyAmount) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := amount.cents;
end;

function CanAfford(const budget, price : TCurrencyAmount) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := budget.cents = price.cents;
end;

end.
