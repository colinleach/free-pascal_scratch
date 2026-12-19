unit Blackjack;

{$mode ObjFPC}{$H+}

interface

function ParseCard(const card : string) : integer;
function FirstTurn(const card1, card2, dealerCard : string) : string;

implementation

uses SysUtils;

function ParseCard(const card : string) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(card);
end;

function FirstTurn(const card1, card2, dealerCard : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := card1 + card2 + dealerCard;
end;

end.
