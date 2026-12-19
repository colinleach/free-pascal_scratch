unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  BlackjackTest = class(TTestCase)
  published
    // Task 1: Calculate the value of any given card
    procedure value_of_ace;
    procedure value_of_two;
    procedure value_of_three;
    procedure value_of_four;
    procedure value_of_five;
    procedure value_of_six;
    procedure value_of_seven;
    procedure value_of_eight;
    procedure value_of_nine;
    procedure value_of_ten;
    procedure value_of_jack;
    procedure value_of_queen;
    procedure value_of_king;
    procedure value_of_joker;
    procedure value_of_an_empty_string;
    // Task 2: Implement the decision logic for the first turn
    procedure first_turn_with_pair_of_aces;
    procedure first_turn_with_pair_of_jacks;
    procedure first_turn_with_pair_of_kings;
    procedure first_turn_with_pair_of_twos;
    procedure first_turn_with_pair_of_fives;
    procedure first_turn_with_blackjack_with_ace_for_dealer;
    procedure first_turn_with_blackjack_with_queen_for_dealer;
    procedure first_turn_with_blackjack_with_five_for_dealer;
    procedure first_turn_with_blackjack_with_nine_for_dealer;
    procedure first_turn_with_score_of_20;
    procedure first_turn_with_score_of_19;
    procedure first_turn_with_score_of_18;
    procedure first_turn_with_score_of_17;
    procedure first_turn_with_score_of_16_with_six_for_dealer;
    procedure first_turn_with_score_of_16_with_seven_for_dealer;
    procedure first_turn_with_score_of_16_with_ace_for_dealer;
    procedure first_turn_with_score_of_15_with_six_for_dealer;
    procedure first_turn_with_score_of_15_with_seven_for_dealer;
    procedure first_turn_with_score_of_15_with_king_for_dealer;
    procedure first_turn_with_score_of_14_with_six_for_dealer;
    procedure first_turn_with_score_of_14_with_seven_for_dealer;
    procedure first_turn_with_score_of_14_with_queen_for_dealer;
    procedure first_turn_with_score_of_13_with_six_for_dealer;
    procedure first_turn_with_score_of_13_with_seven_for_dealer;
    procedure first_turn_with_score_of_13_with_queen_for_dealer;
    procedure first_turn_with_score_of_12_with_six_for_dealer;
    procedure first_turn_with_score_of_12_with_seven_for_dealer;
    procedure first_turn_with_score_of_12_with_queen_for_dealer;
    procedure first_turn_with_score_of_11_with_queen_for_dealer;
    procedure first_turn_with_score_of_10_with_two_for_dealer;
    procedure first_turn_with_score_of_5_with_queen_for_dealer;
    procedure first_turn_with_score_of_4_with_five_for_dealer;
    procedure first_turn_with_score_of_11_with_ace_for_dealer;
    procedure first_turn_with_pair_of_aces_with_jack_for_dealer;
    procedure first_turn_with_blackjack_with_ten_for_dealer;
    procedure first_turn_with_score_of_15_with_ace_for_dealer;
  end;

implementation

uses Blackjack;

// Task 1: Calculate the value of any given card

procedure BlackjackTest.value_of_ace;
begin
  TapAssertTrue(Self, 'value of ace', 11, Blackjack.ParseCard('ace'));
end;

procedure BlackjackTest.value_of_two;
begin
  TapAssertTrue(Self, 'value of two', 2, Blackjack.ParseCard('two'));
end;

procedure BlackjackTest.value_of_three;
begin
  TapAssertTrue(Self, 'value of three', 3, Blackjack.ParseCard('three'));
end;

procedure BlackjackTest.value_of_four;
begin
  TapAssertTrue(Self, 'value of four', 4, Blackjack.ParseCard('four'));
end;

procedure BlackjackTest.value_of_five;
begin
  TapAssertTrue(Self, 'value of five', 5, Blackjack.ParseCard('five'));
end;

procedure BlackjackTest.value_of_six;
begin
  TapAssertTrue(Self, 'value of six', 6, Blackjack.ParseCard('six'));
end;

procedure BlackjackTest.value_of_seven;
begin
  TapAssertTrue(Self, 'value of seven', 7, Blackjack.ParseCard('seven'));
end;

procedure BlackjackTest.value_of_eight;
begin
  TapAssertTrue(Self, 'value of eight', 8, Blackjack.ParseCard('eight'));
end;

procedure BlackjackTest.value_of_nine;
begin
  TapAssertTrue(Self, 'value of nine', 9, Blackjack.ParseCard('nine'));
end;

procedure BlackjackTest.value_of_ten;
begin
  TapAssertTrue(Self, 'value of ten', 10, Blackjack.ParseCard('ten'));
end;

procedure BlackjackTest.value_of_jack;
begin
  TapAssertTrue(Self, 'value of jack', 10, Blackjack.ParseCard('jack'));
end;

procedure BlackjackTest.value_of_queen;
begin
  TapAssertTrue(Self, 'value of queen', 10, Blackjack.ParseCard('queen'));
end;

procedure BlackjackTest.value_of_king;
begin
  TapAssertTrue(Self, 'value of king', 10, Blackjack.ParseCard('king'));
end;

procedure BlackjackTest.value_of_joker;
begin
  TapAssertTrue(Self, 'value of joker', 0, Blackjack.ParseCard('joker'));
end;

procedure BlackjackTest.value_of_an_empty_string;
begin
  TapAssertTrue(Self, 'value of an empty string', 0, Blackjack.ParseCard(''));
end;

// Task 2: Implement the decision logic for the first turn

procedure BlackjackTest.first_turn_with_pair_of_aces;
begin
  TapAssertTrue(Self, 'first turn with pair of aces', 'P', Blackjack.FirstTurn('ace', 'ace', 'ace'));
end;

procedure BlackjackTest.first_turn_with_pair_of_jacks;
begin
  TapAssertTrue(Self, 'first turn with pair of jacks', 'S', Blackjack.FirstTurn('jack', 'jack', 'ace'));
end;

procedure BlackjackTest.first_turn_with_pair_of_kings;
begin
  TapAssertTrue(Self, 'first turn with pair of kings', 'S', Blackjack.FirstTurn('king', 'king', 'ace'));
end;

procedure BlackjackTest.first_turn_with_pair_of_twos;
begin
  TapAssertTrue(Self, 'first turn with pair of twos', 'H', Blackjack.FirstTurn('two', 'two', 'ace'));
end;

procedure BlackjackTest.first_turn_with_pair_of_fives;
begin
  TapAssertTrue(Self, 'first turn with pair of fives', 'H', Blackjack.FirstTurn('five', 'five', 'ace'));
end;

procedure BlackjackTest.first_turn_with_blackjack_with_ace_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with blackjack with ace for dealer', 'S', Blackjack.FirstTurn('ace', 'jack', 'ace'));
end;

procedure BlackjackTest.first_turn_with_blackjack_with_queen_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with blackjack with queen for dealer', 'S', Blackjack.FirstTurn('king', 'ace', 'queen'));
end;

procedure BlackjackTest.first_turn_with_blackjack_with_five_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with blackjack with five for dealer', 'W', Blackjack.FirstTurn('ace', 'ten', 'five'));
end;

procedure BlackjackTest.first_turn_with_blackjack_with_nine_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with blackjack with nine for dealer', 'W', Blackjack.FirstTurn('ace', 'king', 'nine'));
end;

procedure BlackjackTest.first_turn_with_score_of_20;
begin
  TapAssertTrue(Self, 'first turn with score of 20', 'S', Blackjack.FirstTurn('ten', 'king', 'ace'));
end;

procedure BlackjackTest.first_turn_with_score_of_19;
begin
  TapAssertTrue(Self, 'first turn with score of 19', 'S', Blackjack.FirstTurn('ten', 'nine', 'ace'));
end;

procedure BlackjackTest.first_turn_with_score_of_18;
begin
  TapAssertTrue(Self, 'first turn with score of 18', 'S', Blackjack.FirstTurn('ten', 'eight', 'ace'));
end;

procedure BlackjackTest.first_turn_with_score_of_17;
begin
  TapAssertTrue(Self, 'first turn with score of 17', 'S', Blackjack.FirstTurn('seven', 'king', 'ace'));
end;

procedure BlackjackTest.first_turn_with_score_of_16_with_six_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 16 with six for dealer', 'S', Blackjack.FirstTurn('ten', 'six', 'six'));
end;

procedure BlackjackTest.first_turn_with_score_of_16_with_seven_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 16 with seven for dealer', 'H', Blackjack.FirstTurn('ten', 'six', 'seven'));
end;

procedure BlackjackTest.first_turn_with_score_of_16_with_ace_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 16 with ace for dealer', 'H', Blackjack.FirstTurn('ten', 'six', 'ace'));
end;

procedure BlackjackTest.first_turn_with_score_of_15_with_six_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 15 with six for dealer', 'S', Blackjack.FirstTurn('ten', 'five', 'six'));
end;

procedure BlackjackTest.first_turn_with_score_of_15_with_seven_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 15 with seven for dealer', 'H', Blackjack.FirstTurn('ten', 'five', 'seven'));
end;

procedure BlackjackTest.first_turn_with_score_of_15_with_king_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 15 with king for dealer', 'H', Blackjack.FirstTurn('ten', 'five', 'king'));
end;

procedure BlackjackTest.first_turn_with_score_of_14_with_six_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 14 with six for dealer', 'S', Blackjack.FirstTurn('ten', 'four', 'six'));
end;

procedure BlackjackTest.first_turn_with_score_of_14_with_seven_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 14 with seven for dealer', 'H', Blackjack.FirstTurn('ten', 'four', 'seven'));
end;

procedure BlackjackTest.first_turn_with_score_of_14_with_queen_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 14 with queen for dealer', 'H', Blackjack.FirstTurn('ten', 'four', 'queen'));
end;

procedure BlackjackTest.first_turn_with_score_of_13_with_six_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 13 with six for dealer', 'S', Blackjack.FirstTurn('ten', 'three', 'six'));
end;

procedure BlackjackTest.first_turn_with_score_of_13_with_seven_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 13 with seven for dealer', 'H', Blackjack.FirstTurn('ten', 'three', 'seven'));
end;

procedure BlackjackTest.first_turn_with_score_of_13_with_queen_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 13 with queen for dealer', 'H', Blackjack.FirstTurn('ten', 'three', 'queen'));
end;

procedure BlackjackTest.first_turn_with_score_of_12_with_six_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 12 with six for dealer', 'S', Blackjack.FirstTurn('ten', 'two', 'six'));
end;

procedure BlackjackTest.first_turn_with_score_of_12_with_seven_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 12 with seven for dealer', 'H', Blackjack.FirstTurn('ten', 'two', 'seven'));
end;

procedure BlackjackTest.first_turn_with_score_of_12_with_queen_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 12 with queen for dealer', 'H', Blackjack.FirstTurn('ten', 'two', 'queen'));
end;

procedure BlackjackTest.first_turn_with_score_of_11_with_queen_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 11 with queen for dealer', 'H', Blackjack.FirstTurn('nine', 'two', 'queen'));
end;

procedure BlackjackTest.first_turn_with_score_of_10_with_two_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 10 with two for dealer', 'H', Blackjack.FirstTurn('eight', 'two', 'two'));
end;

procedure BlackjackTest.first_turn_with_score_of_5_with_queen_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 5 with queen for dealer', 'H', Blackjack.FirstTurn('three', 'two', 'queen'));
end;

procedure BlackjackTest.first_turn_with_score_of_4_with_five_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 4 with five for dealer', 'H', Blackjack.FirstTurn('two', 'two', 'five'));
end;

procedure BlackjackTest.first_turn_with_score_of_11_with_ace_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 11 with ace for dealer', 'H', Blackjack.FirstTurn('six', 'five', 'ace'));
end;

procedure BlackjackTest.first_turn_with_pair_of_aces_with_jack_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with pair of aces with jack for dealer', 'P', Blackjack.FirstTurn('ace', 'ace', 'jack'));
end;

procedure BlackjackTest.first_turn_with_blackjack_with_ten_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with blackjack with ten for dealer', 'S', Blackjack.FirstTurn('queen', 'ace', 'ten'));
end;

procedure BlackjackTest.first_turn_with_score_of_15_with_ace_for_dealer;
begin
  TapAssertTrue(Self, 'first turn with score of 15 with ace for dealer', 'H', Blackjack.FirstTurn('five', 'queen', 'ace'));
end;

initialization
RegisterTest(BlackjackTest);

end.
