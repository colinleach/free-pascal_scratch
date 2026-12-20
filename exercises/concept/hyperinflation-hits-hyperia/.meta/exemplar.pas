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
  // base * multiplier would wrap round without an error, so check first.
  if base > High(Int64) div multiplier then
    result := '*** Too Big ***'
  else
    result := IntToStr(base * multiplier);
end;

function DisplayLedgerAmount(const base, multiplier : QWord) : string;
begin
  if base > High(QWord) div multiplier then
    result := '*** Too Big ***'
  else
    result := IntToStr(base * multiplier);
end;

function SmallestType(const amount : Int64) : string;
begin
  if (amount >= Low(ShortInt)) and (amount <= High(ShortInt)) then
    result := 'ShortInt'
  else if (amount >= Low(SmallInt)) and (amount <= High(SmallInt)) then
    result := 'SmallInt'
  else if (amount >= Low(LongInt)) and (amount <= High(LongInt)) then
    result := 'LongInt'
  else
    result := 'Int64';
end;

end.
