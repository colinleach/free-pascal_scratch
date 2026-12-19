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

operator = (const a, b : TCurrencyAmount) : boolean;
begin
  result := (a.cents = b.cents) and (a.currency = b.currency);
end;

operator < (const a, b : TCurrencyAmount) : boolean;
begin
  result := (a.currency = b.currency) and (a.cents < b.cents);
end;

operator > (const a, b : TCurrencyAmount) : boolean;
begin
  result := (a.currency = b.currency) and (a.cents > b.cents);
end;

operator + (const a, b : TCurrencyAmount) : TCurrencyAmount;
begin
  result.cents := a.cents + b.cents;
  result.currency := a.currency;
end;

operator - (const a, b : TCurrencyAmount) : TCurrencyAmount;
begin
  result.cents := a.cents - b.cents;
  result.currency := a.currency;
end;

operator * (const amount : TCurrencyAmount; const factor : double) : TCurrencyAmount;
begin
  result.cents := Round(amount.cents * factor);
  result.currency := amount.currency;
end;

operator * (const factor : double; const amount : TCurrencyAmount) : TCurrencyAmount;
begin
  result := amount * factor;
end;

operator := (const amount : TCurrencyAmount) : double;
begin
  result := amount.cents / 100;
end;

operator <= (const a, b : TCurrencyAmount) : boolean;
begin
  result := (a < b) or (a = b);
end;

function CanAfford(const budget, price : TCurrencyAmount) : boolean;
begin
  result := price <= budget;
end;

end.
