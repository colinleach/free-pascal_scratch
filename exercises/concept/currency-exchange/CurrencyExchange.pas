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

uses SysUtils;

function ExchangeMoney(const budget, exchangeRate : double) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := budget + exchangeRate;
end;

function GetChange(const budget, exchangingValue : double) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := budget + exchangingValue;
end;

function GetValueOfBills(const denomination, numberOfBills : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := denomination + numberOfBills;
end;

function GetNumberOfBills(const amount : double; const denomination : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := denomination + Ord(amount <> amount);
end;

function GetLeftoverOfBills(const amount : double; const denomination : integer) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := amount + denomination;
end;

function ExchangeableValue(const budget, exchangeRate : double; const spread, denomination : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := spread + denomination + Ord(budget <> exchangeRate);
end;

end.
