unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  HyperinflationHitsHyperiaTest = class(TTestCase)
  published
    // Task 1: Print bank note denominations
    procedure smallest_denomination;
    procedure middle_denomination;
    procedure largest_denomination;
    procedure highest_int64_fits;
    procedure large_square_fits;
    procedure slightly_larger_square_is_too_big;
    procedure half_the_highest_int64_times_10000_is_too_big;
    procedure product_that_wraps_round_to_positive_is_too_big;
    // Task 2: Record amounts in the new ledger
    procedure small_ledger_amount;
    procedure amount_too_big_for_int64_fits_in_qword;
    procedure highest_qword_fits;
    procedure one_more_than_the_highest_qword_is_too_big;
    procedure product_that_wraps_round_is_too_big_for_qword;
    procedure largest_product_is_too_big;
    // Task 3: Choose the smallest type
    procedure zero_fits_in_a_shortint;
    procedure highest_shortint;
    procedure lowest_shortint;
    procedure one_above_the_highest_shortint;
    procedure one_below_the_lowest_shortint;
    procedure highest_smallint;
    procedure lowest_smallint;
    procedure one_above_the_highest_smallint;
    procedure one_below_the_lowest_smallint;
    procedure highest_longint;
    procedure lowest_longint;
    procedure one_above_the_highest_longint;
    procedure lowest_int64;
  end;

implementation

uses HyperinflationHitsHyperia;

// Task 1: Print bank note denominations

procedure HyperinflationHitsHyperiaTest.smallest_denomination;
begin
  TapAssertTrue(Self, 'smallest denomination', '10000000', HyperinflationHitsHyperia.DisplayDenomination(10000, 1000));
end;

procedure HyperinflationHitsHyperiaTest.middle_denomination;
begin
  TapAssertTrue(Self, 'middle denomination', '50000000', HyperinflationHitsHyperia.DisplayDenomination(50000, 1000));
end;

procedure HyperinflationHitsHyperiaTest.largest_denomination;
begin
  TapAssertTrue(Self, 'largest denomination', '100000000', HyperinflationHitsHyperia.DisplayDenomination(100000, 1000));
end;

procedure HyperinflationHitsHyperiaTest.highest_int64_fits;
begin
  TapAssertTrue(Self, 'highest Int64 fits', '9223372036854775807', HyperinflationHitsHyperia.DisplayDenomination(9223372036854775807, 1));
end;

procedure HyperinflationHitsHyperiaTest.large_square_fits;
begin
  TapAssertTrue(Self, 'large square fits', '9223372030926249001', HyperinflationHitsHyperia.DisplayDenomination(3037000499, 3037000499));
end;

procedure HyperinflationHitsHyperiaTest.slightly_larger_square_is_too_big;
begin
  TapAssertTrue(Self, 'slightly larger square is too big', '*** Too Big ***', HyperinflationHitsHyperia.DisplayDenomination(3037000500, 3037000500));
end;

procedure HyperinflationHitsHyperiaTest.half_the_highest_int64_times_10000_is_too_big;
begin
  TapAssertTrue(Self, 'half the highest Int64 times 10000 is too big', '*** Too Big ***', HyperinflationHitsHyperia.DisplayDenomination(4611686018427387903, 10000));
end;

procedure HyperinflationHitsHyperiaTest.product_that_wraps_round_to_positive_is_too_big;
begin
  TapAssertTrue(Self, 'product that wraps round to positive is too big', '*** Too Big ***', HyperinflationHitsHyperia.DisplayDenomination(4294967296, 4294967297));
end;

// Task 2: Record amounts in the new ledger

procedure HyperinflationHitsHyperiaTest.small_ledger_amount;
begin
  TapAssertTrue(Self, 'small ledger amount', '10000000', HyperinflationHitsHyperia.DisplayLedgerAmount(10000, 1000));
end;

procedure HyperinflationHitsHyperiaTest.amount_too_big_for_int64_fits_in_qword;
begin
  TapAssertTrue(Self, 'amount too big for Int64 fits in QWord', '9223372036854775808', HyperinflationHitsHyperia.DisplayLedgerAmount(4611686018427387904, 2));
end;

procedure HyperinflationHitsHyperiaTest.highest_qword_fits;
begin
  TapAssertTrue(Self, 'highest QWord fits', '18446744073709551615', HyperinflationHitsHyperia.DisplayLedgerAmount(6148914691236517205, 3));
end;

procedure HyperinflationHitsHyperiaTest.one_more_than_the_highest_qword_is_too_big;
begin
  TapAssertTrue(Self, 'one more than the highest QWord is too big', '*** Too Big ***', HyperinflationHitsHyperia.DisplayLedgerAmount(9223372036854775808, 2));
end;

procedure HyperinflationHitsHyperiaTest.product_that_wraps_round_is_too_big_for_qword;
begin
  TapAssertTrue(Self, 'product that wraps round is too big for QWord', '*** Too Big ***', HyperinflationHitsHyperia.DisplayLedgerAmount(4294967296, 4294967297));
end;

procedure HyperinflationHitsHyperiaTest.largest_product_is_too_big;
begin
  TapAssertTrue(Self, 'largest product is too big', '*** Too Big ***', HyperinflationHitsHyperia.DisplayLedgerAmount(18446744073709551615, 18446744073709551615));
end;

// Task 3: Choose the smallest type

procedure HyperinflationHitsHyperiaTest.zero_fits_in_a_shortint;
begin
  TapAssertTrue(Self, 'zero fits in a ShortInt', 'ShortInt', HyperinflationHitsHyperia.SmallestType(0));
end;

procedure HyperinflationHitsHyperiaTest.highest_shortint;
begin
  TapAssertTrue(Self, 'highest ShortInt', 'ShortInt', HyperinflationHitsHyperia.SmallestType(127));
end;

procedure HyperinflationHitsHyperiaTest.lowest_shortint;
begin
  TapAssertTrue(Self, 'lowest ShortInt', 'ShortInt', HyperinflationHitsHyperia.SmallestType(-128));
end;

procedure HyperinflationHitsHyperiaTest.one_above_the_highest_shortint;
begin
  TapAssertTrue(Self, 'one above the highest ShortInt', 'SmallInt', HyperinflationHitsHyperia.SmallestType(128));
end;

procedure HyperinflationHitsHyperiaTest.one_below_the_lowest_shortint;
begin
  TapAssertTrue(Self, 'one below the lowest ShortInt', 'SmallInt', HyperinflationHitsHyperia.SmallestType(-129));
end;

procedure HyperinflationHitsHyperiaTest.highest_smallint;
begin
  TapAssertTrue(Self, 'highest SmallInt', 'SmallInt', HyperinflationHitsHyperia.SmallestType(32767));
end;

procedure HyperinflationHitsHyperiaTest.lowest_smallint;
begin
  TapAssertTrue(Self, 'lowest SmallInt', 'SmallInt', HyperinflationHitsHyperia.SmallestType(-32768));
end;

procedure HyperinflationHitsHyperiaTest.one_above_the_highest_smallint;
begin
  TapAssertTrue(Self, 'one above the highest SmallInt', 'LongInt', HyperinflationHitsHyperia.SmallestType(32768));
end;

procedure HyperinflationHitsHyperiaTest.one_below_the_lowest_smallint;
begin
  TapAssertTrue(Self, 'one below the lowest SmallInt', 'LongInt', HyperinflationHitsHyperia.SmallestType(-32769));
end;

procedure HyperinflationHitsHyperiaTest.highest_longint;
begin
  TapAssertTrue(Self, 'highest LongInt', 'LongInt', HyperinflationHitsHyperia.SmallestType(2147483647));
end;

procedure HyperinflationHitsHyperiaTest.lowest_longint;
begin
  TapAssertTrue(Self, 'lowest LongInt', 'LongInt', HyperinflationHitsHyperia.SmallestType(-2147483648));
end;

procedure HyperinflationHitsHyperiaTest.one_above_the_highest_longint;
begin
  TapAssertTrue(Self, 'one above the highest LongInt', 'Int64', HyperinflationHitsHyperia.SmallestType(2147483648));
end;

procedure HyperinflationHitsHyperiaTest.lowest_int64;
begin
  TapAssertTrue(Self, 'lowest Int64', 'Int64', HyperinflationHitsHyperia.SmallestType(-9223372036854775808));
end;

initialization
RegisterTest(HyperinflationHitsHyperiaTest);

end.
