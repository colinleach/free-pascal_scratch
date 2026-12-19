unit InterestIsInteresting;

{$mode ObjFPC}{$H+}

interface

function InterestRate(const balance : double) : double;
function Interest(const balance : double) : double;
function AnnualBalanceUpdate(const balance : double) : double;
function BalanceAfterYears(const balance : double; const years : integer) : double;
function YearsBeforeDesiredBalance(const balance, targetBalance : double) : integer;

implementation

function InterestRate(const balance : double) : double;
begin
  if balance < 0 then
    result := 3.213
  else if balance < 1000 then
    result := 0.5
  else if balance < 5000 then
    result := 1.621
  else
    result := 2.475;
end;

function Interest(const balance : double) : double;
begin
  result := balance * InterestRate(balance) / 100;
end;

function AnnualBalanceUpdate(const balance : double) : double;
begin
  result := balance + Interest(balance);
end;

function BalanceAfterYears(const balance : double; const years : integer) : double;
var
  year : integer;
begin
  result := balance;
  for year := 1 to years do
    result := AnnualBalanceUpdate(result);
end;

function YearsBeforeDesiredBalance(const balance, targetBalance : double) : integer;
var
  current : double;
begin
  current := balance;
  result := 0;
  while current < targetBalance do
  begin
    current := AnnualBalanceUpdate(current);
    Inc(result);
  end;
end;

end.
