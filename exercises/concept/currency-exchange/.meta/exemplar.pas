unit CurrencyExchange;

{$mode ObjFPC}{$H+}

interface

function ExchangeMoney(const budget, exchangeRate : double) : double;
function GetChange(const budget, exchangingValue : double) : double;
function GetValueOfBills(const denomination, numberOfBills : integer) : integer;
function GetNumberOfBills(const amount : double; const denomination : integer) : integer;
function GetLeftoverOfBills(const amount : double; const denomination : integer) : double;
function ExchangeableValue(const budget, exchangeRate : double; const spread, denomination : integer) : integer;

implementation

function ExchangeMoney(const budget, exchangeRate : double) : double;
begin
  result := budget / exchangeRate;
end;

function GetChange(const budget, exchangingValue : double) : double;
begin
  result := budget - exchangingValue;
end;

function GetValueOfBills(const denomination, numberOfBills : integer) : integer;
begin
  result := denomination * numberOfBills;
end;

function GetNumberOfBills(const amount : double; const denomination : integer) : integer;
begin
  result := Trunc(amount) div denomination;
end;

function GetLeftoverOfBills(const amount : double; const denomination : integer) : double;
begin
  result := amount - GetValueOfBills(denomination, GetNumberOfBills(amount, denomination));
end;

function ExchangeableValue(const budget, exchangeRate : double; const spread, denomination : integer) : integer;
var
  actualRate : double;
  exchanged : double;
begin
  actualRate := exchangeRate * (1 + spread / 100);
  exchanged := ExchangeMoney(budget, actualRate);
  result := GetValueOfBills(denomination, GetNumberOfBills(exchanged, denomination));
end;

end.
