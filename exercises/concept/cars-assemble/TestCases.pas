unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  CarsAssembleTest = class(TTestCase)
  published
    // Task 1: Calculate the success rate
    procedure success_rate_at_speed_0;
    procedure success_rate_at_speed_1;
    procedure success_rate_at_speed_4;
    procedure success_rate_at_speed_5;
    procedure success_rate_at_speed_8;
    procedure success_rate_at_speed_9;
    procedure success_rate_at_speed_10;
    // Task 2: Calculate the production rate per hour
    procedure production_rate_per_hour_at_speed_0;
    procedure production_rate_per_hour_at_speed_1;
    procedure production_rate_per_hour_at_speed_4;
    procedure production_rate_per_hour_at_speed_6;
    procedure production_rate_per_hour_at_speed_7;
    procedure production_rate_per_hour_at_speed_9;
    procedure production_rate_per_hour_at_speed_10;
    // Task 3: Calculate the number of working items produced per minute
    procedure working_items_per_minute_at_speed_0;
    procedure working_items_per_minute_at_speed_1;
    procedure working_items_per_minute_at_speed_5;
    procedure working_items_per_minute_at_speed_6;
    procedure working_items_per_minute_at_speed_8;
    procedure working_items_per_minute_at_speed_9;
    procedure working_items_per_minute_at_speed_10;
  end;

implementation

uses CarsAssemble;

// Task 1: Calculate the success rate

procedure CarsAssembleTest.success_rate_at_speed_0;
begin
  TapAssertTrue(Self, 'success rate at speed 0', 0.0, CarsAssemble.SuccessRate(0), 0.000001);
end;

procedure CarsAssembleTest.success_rate_at_speed_1;
begin
  TapAssertTrue(Self, 'success rate at speed 1', 1.0, CarsAssemble.SuccessRate(1), 0.000001);
end;

procedure CarsAssembleTest.success_rate_at_speed_4;
begin
  TapAssertTrue(Self, 'success rate at speed 4', 1.0, CarsAssemble.SuccessRate(4), 0.000001);
end;

procedure CarsAssembleTest.success_rate_at_speed_5;
begin
  TapAssertTrue(Self, 'success rate at speed 5', 0.9, CarsAssemble.SuccessRate(5), 0.000001);
end;

procedure CarsAssembleTest.success_rate_at_speed_8;
begin
  TapAssertTrue(Self, 'success rate at speed 8', 0.9, CarsAssemble.SuccessRate(8), 0.000001);
end;

procedure CarsAssembleTest.success_rate_at_speed_9;
begin
  TapAssertTrue(Self, 'success rate at speed 9', 0.8, CarsAssemble.SuccessRate(9), 0.000001);
end;

procedure CarsAssembleTest.success_rate_at_speed_10;
begin
  TapAssertTrue(Self, 'success rate at speed 10', 0.77, CarsAssemble.SuccessRate(10), 0.000001);
end;

// Task 2: Calculate the production rate per hour

procedure CarsAssembleTest.production_rate_per_hour_at_speed_0;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 0', 0.0, CarsAssemble.ProductionRatePerHour(0), 0.000001);
end;

procedure CarsAssembleTest.production_rate_per_hour_at_speed_1;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 1', 221.0, CarsAssemble.ProductionRatePerHour(1), 0.000001);
end;

procedure CarsAssembleTest.production_rate_per_hour_at_speed_4;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 4', 884.0, CarsAssemble.ProductionRatePerHour(4), 0.000001);
end;

procedure CarsAssembleTest.production_rate_per_hour_at_speed_6;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 6', 1193.4, CarsAssemble.ProductionRatePerHour(6), 0.000001);
end;

procedure CarsAssembleTest.production_rate_per_hour_at_speed_7;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 7', 1392.3, CarsAssemble.ProductionRatePerHour(7), 0.000001);
end;

procedure CarsAssembleTest.production_rate_per_hour_at_speed_9;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 9', 1591.2, CarsAssemble.ProductionRatePerHour(9), 0.000001);
end;

procedure CarsAssembleTest.production_rate_per_hour_at_speed_10;
begin
  TapAssertTrue(Self, 'production rate per hour at speed 10', 1701.7, CarsAssemble.ProductionRatePerHour(10), 0.000001);
end;

// Task 3: Calculate the number of working items produced per minute

procedure CarsAssembleTest.working_items_per_minute_at_speed_0;
begin
  TapAssertTrue(Self, 'working items per minute at speed 0', 0, CarsAssemble.WorkingItemsPerMinute(0));
end;

procedure CarsAssembleTest.working_items_per_minute_at_speed_1;
begin
  TapAssertTrue(Self, 'working items per minute at speed 1', 3, CarsAssemble.WorkingItemsPerMinute(1));
end;

procedure CarsAssembleTest.working_items_per_minute_at_speed_5;
begin
  TapAssertTrue(Self, 'working items per minute at speed 5', 16, CarsAssemble.WorkingItemsPerMinute(5));
end;

procedure CarsAssembleTest.working_items_per_minute_at_speed_6;
begin
  TapAssertTrue(Self, 'working items per minute at speed 6', 19, CarsAssemble.WorkingItemsPerMinute(6));
end;

procedure CarsAssembleTest.working_items_per_minute_at_speed_8;
begin
  TapAssertTrue(Self, 'working items per minute at speed 8', 26, CarsAssemble.WorkingItemsPerMinute(8));
end;

procedure CarsAssembleTest.working_items_per_minute_at_speed_9;
begin
  TapAssertTrue(Self, 'working items per minute at speed 9', 26, CarsAssemble.WorkingItemsPerMinute(9));
end;

procedure CarsAssembleTest.working_items_per_minute_at_speed_10;
begin
  TapAssertTrue(Self, 'working items per minute at speed 10', 28, CarsAssemble.WorkingItemsPerMinute(10));
end;

initialization
RegisterTest(CarsAssembleTest);

end.
