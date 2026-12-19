unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  InterestIsInterestingTest = class(TTestCase)
  published
    // Task 1: Calculate the interest rate
    procedure interest_rate_for_0_0;
    procedure interest_rate_for_0_000001;
    procedure interest_rate_for_200_75;
    procedure interest_rate_for_999_9999;
    procedure interest_rate_for_1000_0;
    procedure interest_rate_for_1000_0001;
    procedure interest_rate_for_4999_999;
    procedure interest_rate_for_5000_0;
    procedure interest_rate_for_5000_0001;
    procedure interest_rate_for_5639998_742909;
    procedure interest_rate_for_minus_0_000001;
    procedure interest_rate_for_minus_0_123;
    procedure interest_rate_for_minus_300_0;
    procedure interest_rate_for_minus_152964_231;
    // Task 2: Calculate the interest
    procedure interest_on_200_75;
    procedure interest_on_minus_10000_0;
    procedure interest_on_555_55;
    procedure interest_on_4999_99;
    procedure interest_on_34600_8;
    // Task 3: Calculate the annual balance update
    procedure annual_balance_update_for_200_75;
    procedure annual_balance_update_for_0_0;
    procedure annual_balance_update_for_0_000001;
    procedure annual_balance_update_for_1000_0;
    procedure annual_balance_update_for_1000_0001;
    procedure annual_balance_update_for_minus_0_123;
    procedure annual_balance_update_for_minus_152964_231;
    // Task 4: Calculate the balance after some years
    procedure balance_after_200_75_over_0_years;
    procedure balance_after_200_75_over_1_years;
    procedure balance_after_200_75_over_3_years;
    procedure balance_after_1000_0_over_10_years;
    procedure balance_after_4950_0_over_2_years;
    procedure balance_after_minus_100_0_over_5_years;
    // Task 5: Calculate the years before reaching the desired balance
    procedure years_from_200_75_to_214_88;
    procedure years_from_100_0_to_125_8;
    procedure years_from_1000_0_to_1100_0;
    procedure years_from_8080_8_to_9090_9;
    procedure years_from_2345_67_to_12345_6789;
    procedure years_from_1000_0_to_1000_0;
    procedure years_from_1200_0_to_1000_0;
  end;

implementation

uses InterestIsInteresting;

// Task 1: Calculate the interest rate

procedure InterestIsInterestingTest.interest_rate_for_0_0;
begin
  TapAssertTrue(Self, 'interest rate for 0.0', 0.5, InterestIsInteresting.InterestRate(0.0), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_0_000001;
begin
  TapAssertTrue(Self, 'interest rate for 0.000001', 0.5, InterestIsInteresting.InterestRate(0.000001), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_200_75;
begin
  TapAssertTrue(Self, 'interest rate for 200.75', 0.5, InterestIsInteresting.InterestRate(200.75), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_999_9999;
begin
  TapAssertTrue(Self, 'interest rate for 999.9999', 0.5, InterestIsInteresting.InterestRate(999.9999), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_1000_0;
begin
  TapAssertTrue(Self, 'interest rate for 1000.0', 1.621, InterestIsInteresting.InterestRate(1000.0), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_1000_0001;
begin
  TapAssertTrue(Self, 'interest rate for 1000.0001', 1.621, InterestIsInteresting.InterestRate(1000.0001), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_4999_999;
begin
  TapAssertTrue(Self, 'interest rate for 4999.999', 1.621, InterestIsInteresting.InterestRate(4999.999), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_5000_0;
begin
  TapAssertTrue(Self, 'interest rate for 5000.0', 2.475, InterestIsInteresting.InterestRate(5000.0), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_5000_0001;
begin
  TapAssertTrue(Self, 'interest rate for 5000.0001', 2.475, InterestIsInteresting.InterestRate(5000.0001), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_5639998_742909;
begin
  TapAssertTrue(Self, 'interest rate for 5639998.742909', 2.475, InterestIsInteresting.InterestRate(5639998.742909), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_minus_0_000001;
begin
  TapAssertTrue(Self, 'interest rate for -0.000001', 3.213, InterestIsInteresting.InterestRate(-0.000001), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_minus_0_123;
begin
  TapAssertTrue(Self, 'interest rate for -0.123', 3.213, InterestIsInteresting.InterestRate(-0.123), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_minus_300_0;
begin
  TapAssertTrue(Self, 'interest rate for -300.0', 3.213, InterestIsInteresting.InterestRate(-300.0), 0.000001);
end;

procedure InterestIsInterestingTest.interest_rate_for_minus_152964_231;
begin
  TapAssertTrue(Self, 'interest rate for -152964.231', 3.213, InterestIsInteresting.InterestRate(-152964.231), 0.000001);
end;

// Task 2: Calculate the interest

procedure InterestIsInterestingTest.interest_on_200_75;
begin
  TapAssertTrue(Self, 'interest on 200.75', 1.00375, InterestIsInteresting.Interest(200.75), 0.000001);
end;

procedure InterestIsInterestingTest.interest_on_minus_10000_0;
begin
  TapAssertTrue(Self, 'interest on -10000.0', -321.3, InterestIsInteresting.Interest(-10000.0), 0.000001);
end;

procedure InterestIsInterestingTest.interest_on_555_55;
begin
  TapAssertTrue(Self, 'interest on 555.55', 2.77775, InterestIsInteresting.Interest(555.55), 0.000001);
end;

procedure InterestIsInterestingTest.interest_on_4999_99;
begin
  TapAssertTrue(Self, 'interest on 4999.99', 81.0498379, InterestIsInteresting.Interest(4999.99), 0.000001);
end;

procedure InterestIsInterestingTest.interest_on_34600_8;
begin
  TapAssertTrue(Self, 'interest on 34600.8', 856.3698, InterestIsInteresting.Interest(34600.8), 0.000001);
end;

// Task 3: Calculate the annual balance update

procedure InterestIsInterestingTest.annual_balance_update_for_200_75;
begin
  TapAssertTrue(Self, 'annual balance update for 200.75', 201.75375, InterestIsInteresting.AnnualBalanceUpdate(200.75), 0.000001);
end;

procedure InterestIsInterestingTest.annual_balance_update_for_0_0;
begin
  TapAssertTrue(Self, 'annual balance update for 0.0', 0.0, InterestIsInteresting.AnnualBalanceUpdate(0.0), 0.000001);
end;

procedure InterestIsInterestingTest.annual_balance_update_for_0_000001;
begin
  TapAssertTrue(Self, 'annual balance update for 0.000001', 0.000001005, InterestIsInteresting.AnnualBalanceUpdate(0.000001), 0.000001);
end;

procedure InterestIsInterestingTest.annual_balance_update_for_1000_0;
begin
  TapAssertTrue(Self, 'annual balance update for 1000.0', 1016.21, InterestIsInteresting.AnnualBalanceUpdate(1000.0), 0.000001);
end;

procedure InterestIsInterestingTest.annual_balance_update_for_1000_0001;
begin
  TapAssertTrue(Self, 'annual balance update for 1000.0001', 1016.210101621, InterestIsInteresting.AnnualBalanceUpdate(1000.0001), 0.000001);
end;

procedure InterestIsInterestingTest.annual_balance_update_for_minus_0_123;
begin
  TapAssertTrue(Self, 'annual balance update for -0.123', -0.12695199, InterestIsInteresting.AnnualBalanceUpdate(-0.123), 0.000001);
end;

procedure InterestIsInterestingTest.annual_balance_update_for_minus_152964_231;
begin
  TapAssertTrue(Self, 'annual balance update for -152964.231', -157878.97174203, InterestIsInteresting.AnnualBalanceUpdate(-152964.231), 0.000001);
end;

// Task 4: Calculate the balance after some years

procedure InterestIsInterestingTest.balance_after_200_75_over_0_years;
begin
  TapAssertTrue(Self, 'balance after 200.75 over 0 years', 200.75, InterestIsInteresting.BalanceAfterYears(200.75, 0), 0.000001);
end;

procedure InterestIsInterestingTest.balance_after_200_75_over_1_years;
begin
  TapAssertTrue(Self, 'balance after 200.75 over 1 years', 201.75375, InterestIsInteresting.BalanceAfterYears(200.75, 1), 0.000001);
end;

procedure InterestIsInterestingTest.balance_after_200_75_over_3_years;
begin
  TapAssertTrue(Self, 'balance after 200.75 over 3 years', 203.77633134375, InterestIsInteresting.BalanceAfterYears(200.75, 3), 0.000001);
end;

procedure InterestIsInterestingTest.balance_after_1000_0_over_10_years;
begin
  TapAssertTrue(Self, 'balance after 1000.0 over 10 years', 1174.4502985601198, InterestIsInteresting.BalanceAfterYears(1000.0, 10), 0.000001);
end;

procedure InterestIsInterestingTest.balance_after_4950_0_over_2_years;
begin
  TapAssertTrue(Self, 'balance after 4950.0 over 2 years', 5154.737927624999, InterestIsInteresting.BalanceAfterYears(4950.0, 2), 0.000001);
end;

procedure InterestIsInterestingTest.balance_after_minus_100_0_over_5_years;
begin
  TapAssertTrue(Self, 'balance after -100.0 over 5 years', -117.13104216849122, InterestIsInteresting.BalanceAfterYears(-100.0, 5), 0.000001);
end;

// Task 5: Calculate the years before reaching the desired balance

procedure InterestIsInterestingTest.years_from_200_75_to_214_88;
begin
  TapAssertTrue(Self, 'years from 200.75 to 214.88', 14, InterestIsInteresting.YearsBeforeDesiredBalance(200.75, 214.88));
end;

procedure InterestIsInterestingTest.years_from_100_0_to_125_8;
begin
  TapAssertTrue(Self, 'years from 100.0 to 125.8', 47, InterestIsInteresting.YearsBeforeDesiredBalance(100.0, 125.8));
end;

procedure InterestIsInterestingTest.years_from_1000_0_to_1100_0;
begin
  TapAssertTrue(Self, 'years from 1000.0 to 1100.0', 6, InterestIsInteresting.YearsBeforeDesiredBalance(1000.0, 1100.0));
end;

procedure InterestIsInterestingTest.years_from_8080_8_to_9090_9;
begin
  TapAssertTrue(Self, 'years from 8080.8 to 9090.9', 5, InterestIsInteresting.YearsBeforeDesiredBalance(8080.8, 9090.9));
end;

procedure InterestIsInterestingTest.years_from_2345_67_to_12345_6789;
begin
  TapAssertTrue(Self, 'years from 2345.67 to 12345.6789', 85, InterestIsInteresting.YearsBeforeDesiredBalance(2345.67, 12345.6789));
end;

procedure InterestIsInterestingTest.years_from_1000_0_to_1000_0;
begin
  TapAssertTrue(Self, 'years from 1000.0 to 1000.0', 0, InterestIsInteresting.YearsBeforeDesiredBalance(1000.0, 1000.0));
end;

procedure InterestIsInterestingTest.years_from_1200_0_to_1000_0;
begin
  TapAssertTrue(Self, 'years from 1200.0 to 1000.0', 0, InterestIsInteresting.YearsBeforeDesiredBalance(1200.0, 1000.0));
end;

initialization
RegisterTest(InterestIsInterestingTest);

end.
