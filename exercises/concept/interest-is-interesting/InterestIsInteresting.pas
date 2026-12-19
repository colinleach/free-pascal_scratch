unit InterestIsInteresting;

{$mode ObjFPC}{$H+}

interface

function InterestRate(const balance : double) : double;
function Interest(const balance : double) : double;
function AnnualBalanceUpdate(const balance : double) : double;
function BalanceAfterYears(const balance : double; const years : integer) : double;
function YearsBeforeDesiredBalance(const balance, targetBalance : double) : integer;

implementation

uses SysUtils;

function InterestRate(const balance : double) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := balance;
end;

function Interest(const balance : double) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := balance;
end;

function AnnualBalanceUpdate(const balance : double) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := balance;
end;

function BalanceAfterYears(const balance : double; const years : integer) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := balance + years;
end;

function YearsBeforeDesiredBalance(const balance, targetBalance : double) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Trunc(balance + targetBalance);
end;

end.
