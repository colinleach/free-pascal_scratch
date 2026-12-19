unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  CurrencyExchangeTest = class(TTestCase)
  published
    // Task 1: Estimate value after exchange
    procedure exchange_127_5_at_rate_1_2;
    procedure exchange_100000_at_rate_0_8;
    procedure exchange_700000_at_rate_10;
    // Task 2: Calculate currency left after an exchange
    procedure change_from_127_5_less_120;
    procedure change_from_463000_less_5000;
    procedure change_from_1250_less_120;
    procedure change_from_15000_less_1380;
    // Task 3: Calculate value of bills
    procedure value_of_128_bills_of_5;
    procedure value_of_128_bills_of_10000;
    procedure value_of_360_bills_of_50;
    procedure value_of_200_bills_of_200;
    procedure value_of_no_bills;
    // Task 4: Calculate number of bills
    procedure bills_of_5_for_127_5;
    procedure bills_of_50000_for_163270;
    procedure bills_of_1000_for_54361;
    procedure bills_of_100_for_99_99;
    procedure bills_of_10_for_29_9;
    // Task 5: Calculate leftover after exchanging into bills
    procedure leftover_from_127_5_in_bills_of_20;
    procedure leftover_from_10_1_in_bills_of_10;
    procedure leftover_from_654321_in_bills_of_5;
    procedure leftover_from_3_14_in_bills_of_2;
    procedure leftover_from_60_in_bills_of_20;
    // Task 6: Calculate value after exchange
    procedure exchangeable_127_25_at_1_2_spread_10_in_bills_of_20;
    procedure exchangeable_127_25_at_1_2_spread_10_in_bills_of_5;
    procedure exchangeable_100000_at_10_61_spread_10_in_bills_of_1;
    procedure exchangeable_1500_at_0_84_spread_25_in_bills_of_40;
    procedure exchangeable_100_at_1_0_spread_0_in_bills_of_10;
    procedure exchangeable_470000_at_1050_spread_30_in_bills_of_10000;
    procedure exchangeable_470000_at_0_0009_spread_30_in_bills_of_700;
    procedure exchangeable_425_33_at_0_0009_spread_30_in_bills_of_700;
  end;

implementation

uses CurrencyExchange;

// Task 1: Estimate value after exchange

procedure CurrencyExchangeTest.exchange_127_5_at_rate_1_2;
begin
  TapAssertTrue(Self, 'exchange 127.5 at rate 1.2', 106.25, CurrencyExchange.ExchangeMoney(127.5, 1.2), 0.000001);
end;

procedure CurrencyExchangeTest.exchange_100000_at_rate_0_8;
begin
  TapAssertTrue(Self, 'exchange 100000 at rate 0.8', 125000.0, CurrencyExchange.ExchangeMoney(100000.0, 0.8), 0.000001);
end;

procedure CurrencyExchangeTest.exchange_700000_at_rate_10;
begin
  TapAssertTrue(Self, 'exchange 700000 at rate 10', 70000.0, CurrencyExchange.ExchangeMoney(700000.0, 10.0), 0.000001);
end;

// Task 2: Calculate currency left after an exchange

procedure CurrencyExchangeTest.change_from_127_5_less_120;
begin
  TapAssertTrue(Self, 'change from 127.5 less 120', 7.5, CurrencyExchange.GetChange(127.5, 120.0), 0.000001);
end;

procedure CurrencyExchangeTest.change_from_463000_less_5000;
begin
  TapAssertTrue(Self, 'change from 463000 less 5000', 458000.0, CurrencyExchange.GetChange(463000.0, 5000.0), 0.000001);
end;

procedure CurrencyExchangeTest.change_from_1250_less_120;
begin
  TapAssertTrue(Self, 'change from 1250 less 120', 1130.0, CurrencyExchange.GetChange(1250.0, 120.0), 0.000001);
end;

procedure CurrencyExchangeTest.change_from_15000_less_1380;
begin
  TapAssertTrue(Self, 'change from 15000 less 1380', 13620.0, CurrencyExchange.GetChange(15000.0, 1380.0), 0.000001);
end;

// Task 3: Calculate value of bills

procedure CurrencyExchangeTest.value_of_128_bills_of_5;
begin
  TapAssertTrue(Self, 'value of 128 bills of 5', 640, CurrencyExchange.GetValueOfBills(5, 128));
end;

procedure CurrencyExchangeTest.value_of_128_bills_of_10000;
begin
  TapAssertTrue(Self, 'value of 128 bills of 10000', 1280000, CurrencyExchange.GetValueOfBills(10000, 128));
end;

procedure CurrencyExchangeTest.value_of_360_bills_of_50;
begin
  TapAssertTrue(Self, 'value of 360 bills of 50', 18000, CurrencyExchange.GetValueOfBills(50, 360));
end;

procedure CurrencyExchangeTest.value_of_200_bills_of_200;
begin
  TapAssertTrue(Self, 'value of 200 bills of 200', 40000, CurrencyExchange.GetValueOfBills(200, 200));
end;

procedure CurrencyExchangeTest.value_of_no_bills;
begin
  TapAssertTrue(Self, 'value of no bills', 0, CurrencyExchange.GetValueOfBills(20, 0));
end;

// Task 4: Calculate number of bills

procedure CurrencyExchangeTest.bills_of_5_for_127_5;
begin
  TapAssertTrue(Self, 'bills of 5 for 127.5', 25, CurrencyExchange.GetNumberOfBills(127.5, 5));
end;

procedure CurrencyExchangeTest.bills_of_50000_for_163270;
begin
  TapAssertTrue(Self, 'bills of 50000 for 163270', 3, CurrencyExchange.GetNumberOfBills(163270.0, 50000));
end;

procedure CurrencyExchangeTest.bills_of_1000_for_54361;
begin
  TapAssertTrue(Self, 'bills of 1000 for 54361', 54, CurrencyExchange.GetNumberOfBills(54361.0, 1000));
end;

procedure CurrencyExchangeTest.bills_of_100_for_99_99;
begin
  TapAssertTrue(Self, 'bills of 100 for 99.99', 0, CurrencyExchange.GetNumberOfBills(99.99, 100));
end;

procedure CurrencyExchangeTest.bills_of_10_for_29_9;
begin
  TapAssertTrue(Self, 'bills of 10 for 29.9', 2, CurrencyExchange.GetNumberOfBills(29.9, 10));
end;

// Task 5: Calculate leftover after exchanging into bills

procedure CurrencyExchangeTest.leftover_from_127_5_in_bills_of_20;
begin
  TapAssertTrue(Self, 'leftover from 127.5 in bills of 20', 7.5, CurrencyExchange.GetLeftoverOfBills(127.5, 20), 0.000001);
end;

procedure CurrencyExchangeTest.leftover_from_10_1_in_bills_of_10;
begin
  TapAssertTrue(Self, 'leftover from 10.1 in bills of 10', 0.1, CurrencyExchange.GetLeftoverOfBills(10.1, 10), 0.000001);
end;

procedure CurrencyExchangeTest.leftover_from_654321_in_bills_of_5;
begin
  TapAssertTrue(Self, 'leftover from 654321 in bills of 5', 1.0, CurrencyExchange.GetLeftoverOfBills(654321.0, 5), 0.000001);
end;

procedure CurrencyExchangeTest.leftover_from_3_14_in_bills_of_2;
begin
  TapAssertTrue(Self, 'leftover from 3.14 in bills of 2', 1.14, CurrencyExchange.GetLeftoverOfBills(3.14, 2), 0.000001);
end;

procedure CurrencyExchangeTest.leftover_from_60_in_bills_of_20;
begin
  TapAssertTrue(Self, 'leftover from 60 in bills of 20', 0.0, CurrencyExchange.GetLeftoverOfBills(60.0, 20), 0.000001);
end;

// Task 6: Calculate value after exchange

procedure CurrencyExchangeTest.exchangeable_127_25_at_1_2_spread_10_in_bills_of_20;
begin
  TapAssertTrue(Self, 'exchangeable 127.25 at 1.2 spread 10 in bills of 20', 80, CurrencyExchange.ExchangeableValue(127.25, 1.2, 10, 20));
end;

procedure CurrencyExchangeTest.exchangeable_127_25_at_1_2_spread_10_in_bills_of_5;
begin
  TapAssertTrue(Self, 'exchangeable 127.25 at 1.2 spread 10 in bills of 5', 95, CurrencyExchange.ExchangeableValue(127.25, 1.2, 10, 5));
end;

procedure CurrencyExchangeTest.exchangeable_100000_at_10_61_spread_10_in_bills_of_1;
begin
  TapAssertTrue(Self, 'exchangeable 100000 at 10.61 spread 10 in bills of 1', 8568, CurrencyExchange.ExchangeableValue(100000.0, 10.61, 10, 1));
end;

procedure CurrencyExchangeTest.exchangeable_1500_at_0_84_spread_25_in_bills_of_40;
begin
  TapAssertTrue(Self, 'exchangeable 1500 at 0.84 spread 25 in bills of 40', 1400, CurrencyExchange.ExchangeableValue(1500.0, 0.84, 25, 40));
end;

procedure CurrencyExchangeTest.exchangeable_100_at_1_0_spread_0_in_bills_of_10;
begin
  TapAssertTrue(Self, 'exchangeable 100 at 1.0 spread 0 in bills of 10', 100, CurrencyExchange.ExchangeableValue(100.0, 1.0, 0, 10));
end;

procedure CurrencyExchangeTest.exchangeable_470000_at_1050_spread_30_in_bills_of_10000;
begin
  TapAssertTrue(Self, 'exchangeable 470000 at 1050 spread 30 in bills of 10000', 0, CurrencyExchange.ExchangeableValue(470000.0, 1050.0, 30, 10000));
end;

procedure CurrencyExchangeTest.exchangeable_470000_at_0_0009_spread_30_in_bills_of_700;
begin
  TapAssertTrue(Self, 'exchangeable 470000 at 0.0009 spread 30 in bills of 700', 401709000, CurrencyExchange.ExchangeableValue(470000.0, 0.0009, 30, 700));
end;

procedure CurrencyExchangeTest.exchangeable_425_33_at_0_0009_spread_30_in_bills_of_700;
begin
  TapAssertTrue(Self, 'exchangeable 425.33 at 0.0009 spread 30 in bills of 700', 363300, CurrencyExchange.ExchangeableValue(425.33, 0.0009, 30, 700));
end;

initialization
RegisterTest(CurrencyExchangeTest);

end.
