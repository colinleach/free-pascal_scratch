unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  HyperiaForexTest = class(TTestCase)
  published
    // Task 1: Test currency amounts for equality
    procedure equal_amounts_are_equal;
    procedure amounts_with_different_cents_are_not_equal;
    procedure amounts_in_different_currencies_are_not_equal;
    procedure equal_amounts_do_not_differ;
    procedure amounts_with_different_cents_differ;
    // Task 2: Compare currency amounts
    procedure larger_amount_is_greater;
    procedure smaller_amount_is_not_greater;
    procedure equal_amounts_are_not_greater;
    procedure smaller_amount_is_less;
    procedure larger_amount_is_not_less;
    procedure different_currencies_are_not_greater;
    procedure different_currencies_are_not_less;
    // Task 3: Add and subtract currency amounts
    procedure add_two_amounts;
    procedure add_two_amounts_in_us_dollars;
    procedure subtract_a_smaller_amount;
    procedure subtract_a_larger_amount;
    // Task 4: Multiply currency amounts
    procedure multiply_an_amount_by_a_whole_factor;
    procedure multiply_an_amount_by_a_fraction;
    procedure multiply_with_the_factor_first;
    procedure multiply_and_round_a_half_down_to_even;
    procedure multiply_and_round_a_half_up_to_even;
    // Task 5: Convert a currency amount to a number
    procedure convert_an_amount_to_dollars;
    procedure convert_whole_dollars;
    procedure convert_a_few_cents;
    // Task 6: Check if a price is affordable
    procedure can_afford_a_cheaper_price;
    procedure can_afford_a_price_equal_to_the_budget;
    procedure cannot_afford_a_price_one_cent_too_high;
    procedure cannot_afford_a_price_in_another_currency;
    procedure cannot_afford_a_cheap_price_in_another_currency;
  end;

implementation

uses SysUtils, HyperiaForex;

// Builds an amount for a test.
function Amount(const cents : integer; const currency : TCurrency) : TCurrencyAmount;
begin
  result.cents := cents;
  result.currency := currency;
end;

// TapAssertTrue cannot compare a TCurrencyAmount, so the tests compare it as text, such as '15500 curHD'.
function AmountText(const amount : TCurrencyAmount) : string;
var
  currency : string;
begin
  WriteStr(currency, amount.currency);
  result := IntToStr(amount.cents) + ' ' + currency;
end;

// Task 1: Test currency amounts for equality

procedure HyperiaForexTest.equal_amounts_are_equal;
begin
  TapAssertTrue(Self, 'equal amounts are equal', true, Amount(5500, curHD) = Amount(5500, curHD));
end;

procedure HyperiaForexTest.amounts_with_different_cents_are_not_equal;
begin
  TapAssertTrue(Self, 'amounts with different cents are not equal', false, Amount(5500, curHD) = Amount(5000, curHD));
end;

procedure HyperiaForexTest.amounts_in_different_currencies_are_not_equal;
begin
  TapAssertTrue(Self, 'amounts in different currencies are not equal', false, Amount(5500, curHD) = Amount(5500, curUSD));
end;

procedure HyperiaForexTest.equal_amounts_do_not_differ;
begin
  TapAssertTrue(Self, 'equal amounts do not differ', false, Amount(5500, curHD) <> Amount(5500, curHD));
end;

procedure HyperiaForexTest.amounts_with_different_cents_differ;
begin
  TapAssertTrue(Self, 'amounts with different cents differ', true, Amount(5500, curHD) <> Amount(5000, curHD));
end;

// Task 2: Compare currency amounts

procedure HyperiaForexTest.larger_amount_is_greater;
begin
  TapAssertTrue(Self, 'larger amount is greater', true, Amount(5500, curHD) > Amount(5000, curHD));
end;

procedure HyperiaForexTest.smaller_amount_is_not_greater;
begin
  TapAssertTrue(Self, 'smaller amount is not greater', false, Amount(5000, curHD) > Amount(5500, curHD));
end;

procedure HyperiaForexTest.equal_amounts_are_not_greater;
begin
  TapAssertTrue(Self, 'equal amounts are not greater', false, Amount(5500, curHD) > Amount(5500, curHD));
end;

procedure HyperiaForexTest.smaller_amount_is_less;
begin
  TapAssertTrue(Self, 'smaller amount is less', true, Amount(5000, curUSD) < Amount(5500, curUSD));
end;

procedure HyperiaForexTest.larger_amount_is_not_less;
begin
  TapAssertTrue(Self, 'larger amount is not less', false, Amount(5500, curUSD) < Amount(5000, curUSD));
end;

procedure HyperiaForexTest.different_currencies_are_not_greater;
begin
  TapAssertTrue(Self, 'different currencies are not greater', false, Amount(5500, curUSD) > Amount(5000, curHD));
end;

procedure HyperiaForexTest.different_currencies_are_not_less;
begin
  TapAssertTrue(Self, 'different currencies are not less', false, Amount(5000, curUSD) < Amount(5500, curHD));
end;

// Task 3: Add and subtract currency amounts

procedure HyperiaForexTest.add_two_amounts;
begin
  TapAssertTrue(Self, 'add two amounts', '15500 curHD', AmountText(Amount(5500, curHD) + Amount(10000, curHD)));
end;

procedure HyperiaForexTest.add_two_amounts_in_us_dollars;
begin
  TapAssertTrue(Self, 'add two amounts in us dollars', '1234 curUSD', AmountText(Amount(1200, curUSD) + Amount(34, curUSD)));
end;

procedure HyperiaForexTest.subtract_a_smaller_amount;
begin
  TapAssertTrue(Self, 'subtract a smaller amount', '4500 curHD', AmountText(Amount(10000, curHD) - Amount(5500, curHD)));
end;

procedure HyperiaForexTest.subtract_a_larger_amount;
begin
  TapAssertTrue(Self, 'subtract a larger amount', '-4500 curUSD', AmountText(Amount(5500, curUSD) - Amount(10000, curUSD)));
end;

// Task 4: Multiply currency amounts

procedure HyperiaForexTest.multiply_an_amount_by_a_whole_factor;
begin
  TapAssertTrue(Self, 'multiply an amount by a whole factor', '2000 curHD', AmountText(Amount(1000, curHD) * 2.0));
end;

procedure HyperiaForexTest.multiply_an_amount_by_a_fraction;
begin
  TapAssertTrue(Self, 'multiply an amount by a fraction', '1250 curUSD', AmountText(Amount(1000, curUSD) * 1.25));
end;

procedure HyperiaForexTest.multiply_with_the_factor_first;
begin
  TapAssertTrue(Self, 'multiply with the factor first', '3000 curUSD', AmountText(1.5 * Amount(2000, curUSD)));
end;

procedure HyperiaForexTest.multiply_and_round_a_half_down_to_even;
begin
  TapAssertTrue(Self, 'multiply and round a half down to even', '500 curHD', AmountText(Amount(1001, curHD) * 0.5));
end;

procedure HyperiaForexTest.multiply_and_round_a_half_up_to_even;
begin
  TapAssertTrue(Self, 'multiply and round a half up to even', '502 curHD', AmountText(0.5 * Amount(1003, curHD)));
end;

// Task 5: Convert a currency amount to a number

procedure HyperiaForexTest.convert_an_amount_to_dollars;
var
  dollars : double;
begin
  dollars := Amount(5550, curHD);
  TapAssertTrue(Self, 'convert an amount to dollars', 55.5, dollars, 0.000001);
end;

procedure HyperiaForexTest.convert_whole_dollars;
var
  dollars : double;
begin
  dollars := Amount(300, curUSD);
  TapAssertTrue(Self, 'convert whole dollars', 3.0, dollars, 0.000001);
end;

procedure HyperiaForexTest.convert_a_few_cents;
var
  dollars : double;
begin
  dollars := Amount(7, curHD);
  TapAssertTrue(Self, 'convert a few cents', 0.07, dollars, 0.000001);
end;

// Task 6: Check if a price is affordable

procedure HyperiaForexTest.can_afford_a_cheaper_price;
begin
  TapAssertTrue(Self, 'can afford a cheaper price', true, HyperiaForex.CanAfford(Amount(10000, curHD), Amount(5500, curHD)));
end;

procedure HyperiaForexTest.can_afford_a_price_equal_to_the_budget;
begin
  TapAssertTrue(Self, 'can afford a price equal to the budget', true, HyperiaForex.CanAfford(Amount(5500, curUSD), Amount(5500, curUSD)));
end;

procedure HyperiaForexTest.cannot_afford_a_price_one_cent_too_high;
begin
  TapAssertTrue(Self, 'cannot afford a price one cent too high', false, HyperiaForex.CanAfford(Amount(5500, curHD), Amount(5501, curHD)));
end;

procedure HyperiaForexTest.cannot_afford_a_price_in_another_currency;
begin
  TapAssertTrue(Self, 'cannot afford a price in another currency', false, HyperiaForex.CanAfford(Amount(5500, curUSD), Amount(5500, curHD)));
end;

procedure HyperiaForexTest.cannot_afford_a_cheap_price_in_another_currency;
begin
  TapAssertTrue(Self, 'cannot afford a cheap price in another currency', false, HyperiaForex.CanAfford(Amount(10000, curUSD), Amount(100, curHD)));
end;

initialization
RegisterTest(HyperiaForexTest);

end.
