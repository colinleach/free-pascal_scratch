unit HyperinflationHitsHyperia;

{$mode ObjFPC}{$H+}

interface

function DisplayDenomination(const base, multiplier : Int64) : string;
function DisplayLedgerAmount(const base, multiplier : QWord) : string;
function SmallestType(const amount : Int64) : string;

implementation

uses SysUtils;

function DisplayDenomination(const base, multiplier : Int64) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := IntToStr(base - multiplier);
end;

function DisplayLedgerAmount(const base, multiplier : QWord) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := IntToStr(base - multiplier);
end;

function SmallestType(const amount : Int64) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := IntToStr(amount);
end;

end.
