unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  LasagnaTest = class(TTestCase)
  published
    // Task 1: Set the expected bake time
    procedure expected_bake_time_is_60_minutes;
    // Task 2: Calculate the preparation time in minutes
    procedure preparation_time_for_zero_layers;
    procedure preparation_time_for_one_layer;
    procedure preparation_time_for_four_layers;
    procedure preparation_time_for_ten_layers;
    // Task 3: Calculate the remaining oven time in minutes
    procedure remaining_time_before_baking;
    procedure remaining_time_after_50_minutes;
    procedure remaining_time_when_baking_is_done;
    // Task 4: Calculate the total working time in minutes
    procedure total_time_for_one_layer_before_baking;
    procedure total_time_for_three_layers_after_20_minutes;
    procedure total_time_for_four_layers_after_8_minutes;
  end;

implementation

uses Lasagna;

// Task 1: Set the expected bake time

procedure LasagnaTest.expected_bake_time_is_60_minutes;
begin
  TapAssertTrue(Self, 'expected bake time is 60 minutes', 60, Lasagna.ExpectedBakeTime);
end;

// Task 2: Calculate the preparation time in minutes

procedure LasagnaTest.preparation_time_for_zero_layers;
begin
  TapAssertTrue(Self, 'preparation time for zero layers', 0, Lasagna.PreparationTime(0));
end;

procedure LasagnaTest.preparation_time_for_one_layer;
begin
  TapAssertTrue(Self, 'preparation time for one layer', 2, Lasagna.PreparationTime(1));
end;

procedure LasagnaTest.preparation_time_for_four_layers;
begin
  TapAssertTrue(Self, 'preparation time for four layers', 8, Lasagna.PreparationTime(4));
end;

procedure LasagnaTest.preparation_time_for_ten_layers;
begin
  TapAssertTrue(Self, 'preparation time for ten layers', 20, Lasagna.PreparationTime(10));
end;

// Task 3: Calculate the remaining oven time in minutes

procedure LasagnaTest.remaining_time_before_baking;
begin
  TapAssertTrue(Self, 'remaining time before baking', 60, Lasagna.RemainingTime(0));
end;

procedure LasagnaTest.remaining_time_after_50_minutes;
begin
  TapAssertTrue(Self, 'remaining time after 50 minutes', 10, Lasagna.RemainingTime(50));
end;

procedure LasagnaTest.remaining_time_when_baking_is_done;
begin
  TapAssertTrue(Self, 'remaining time when baking is done', 0, Lasagna.RemainingTime(60));
end;

// Task 4: Calculate the total working time in minutes

procedure LasagnaTest.total_time_for_one_layer_before_baking;
begin
  TapAssertTrue(Self, 'total time for one layer before baking', 2, Lasagna.TotalWorkingTime(1, 0));
end;

procedure LasagnaTest.total_time_for_three_layers_after_20_minutes;
begin
  TapAssertTrue(Self, 'total time for three layers after 20 minutes', 26, Lasagna.TotalWorkingTime(3, 20));
end;

procedure LasagnaTest.total_time_for_four_layers_after_8_minutes;
begin
  TapAssertTrue(Self, 'total time for four layers after 8 minutes', 16, Lasagna.TotalWorkingTime(4, 8));
end;

initialization
RegisterTest(LasagnaTest);

end.
