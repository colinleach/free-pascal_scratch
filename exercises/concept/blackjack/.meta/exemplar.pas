unit Blackjack;

{$mode ObjFPC}{$H+}

interface

function ParseCard(const card : string) : integer;
function FirstTurn(const card1, card2, dealerCard : string) : string;

implementation

function ParseCard(const card : string) : integer;
begin
  case card of
    'ace': result := 11;
    'two': result := 2;
    'three': result := 3;
    'four': result := 4;
    'five': result := 5;
    'six': result := 6;
    'seven': result := 7;
    'eight': result := 8;
    'nine': result := 9;
    'ten', 'jack', 'queen', 'king': result := 10;
  else
    result := 0;
  end;
end;

function FirstTurn(const card1, card2, dealerCard : string) : string;
var
  score, dealerScore : integer;
begin
  score := ParseCard(card1) + ParseCard(card2);
  dealerScore := ParseCard(dealerCard);
  case score of
    22: result := 'P';
    21:
      if dealerScore < 10 then
        result := 'W'
      else
        result := 'S';
    17..20: result := 'S';
    12..16:
      if dealerScore < 7 then
        result := 'S'
      else
        result := 'H';
  else
    result := 'H';
  end;
end;

end.
