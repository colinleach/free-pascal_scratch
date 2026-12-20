unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  WeighingMachineTest = class(TTestCase)
  published
    // Task 1: Set the precision
    procedure precision_is_set_by_the_constructor;
    procedure precision_of_1;
    procedure precision_of_0;
    procedure each_machine_has_its_own_precision;
    // Task 2: Set the weight
    procedure weight_can_be_set_and_read;
    procedure weight_can_be_changed;
    procedure weight_of_0;
    procedure each_machine_has_its_own_weight;
    procedure negative_weight_is_rejected;
    procedure small_negative_weight_is_rejected;
    procedure weight_of_0_is_not_rejected;
    procedure rejected_weight_leaves_the_weight_unchanged;
    // Task 3: Set the tare adjustment
    procedure tare_adjustment_can_be_set_and_read;
    procedure tare_adjustment_can_be_negative;
    procedure tare_adjustment_of_0;
    procedure each_machine_has_its_own_tare_adjustment;
    procedure default_tare_adjustment_is_5;
    procedure default_tare_adjustment_with_precision_1;
    procedure default_tare_adjustment_can_be_changed;
    // Task 4: Display the weight
    procedure display_weight;
    procedure display_weight_with_precision_1;
    procedure display_weight_with_precision_0;
    procedure display_weight_shows_trailing_zeros;
    procedure display_weight_with_the_default_tare_adjustment;
    procedure display_weight_with_a_negative_tare_adjustment;
    procedure display_weight_can_be_negative;
    procedure display_weight_follows_a_new_weight;
  end;

implementation

uses SysUtils, WeighingMachine;

// The class and message of the exception that setting the weight raises, or 'no exception'.
function WeightErrorFrom(const machine : TWeighingMachine; const weight : double) : string;
begin
  result := 'no exception';
  try
    machine.Weight := weight;
  except
    on E : ENotImplemented do
      raise;
    on E : Exception do
      result := E.ClassName + ': ' + E.Message;
  end;
end;

// Task 1: Set the precision

procedure WeighingMachineTest.precision_is_set_by_the_constructor;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    TapAssertTrue(Self, 'precision is set by the constructor', 3, machine.Precision);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.precision_of_1;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(1);
  try
    TapAssertTrue(Self, 'precision of 1', 1, machine.Precision);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.precision_of_0;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(0);
  try
    TapAssertTrue(Self, 'precision of 0', 0, machine.Precision);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.each_machine_has_its_own_precision;
var
  machine : TWeighingMachine;
  other : TWeighingMachine;
begin
  other := nil;
  machine := TWeighingMachine.Create(3);
  try
    other := TWeighingMachine.Create(1);
    TapAssertTrue(Self, 'each machine has its own precision', 3, machine.Precision);
  finally
    other.Free;
    machine.Free;
  end;
end;

// Task 2: Set the weight

procedure WeighingMachineTest.weight_can_be_set_and_read;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 60.5;
    TapAssertTrue(Self, 'weight can be set and read', 60.5, machine.Weight, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.weight_can_be_changed;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 60.5;
    machine.Weight := 72.25;
    TapAssertTrue(Self, 'weight can be changed', 72.25, machine.Weight, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.weight_of_0;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 12.0;
    machine.Weight := 0.0;
    TapAssertTrue(Self, 'weight of 0', 0.0, machine.Weight, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.each_machine_has_its_own_weight;
var
  machine : TWeighingMachine;
  other : TWeighingMachine;
begin
  other := nil;
  machine := TWeighingMachine.Create(3);
  try
    other := TWeighingMachine.Create(3);
    machine.Weight := 60.5;
    other.Weight := 80.0;
    TapAssertTrue(Self, 'each machine has its own weight', 60.5, machine.Weight, 0.000001);
  finally
    other.Free;
    machine.Free;
  end;
end;

procedure WeighingMachineTest.negative_weight_is_rejected;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    TapAssertTrue(Self, 'negative weight is rejected', 'EArgumentOutOfRangeException: Weight cannot be negative', WeightErrorFrom(machine, -10.0));
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.small_negative_weight_is_rejected;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    TapAssertTrue(Self, 'small negative weight is rejected', 'EArgumentOutOfRangeException: Weight cannot be negative', WeightErrorFrom(machine, -0.001));
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.weight_of_0_is_not_rejected;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    TapAssertTrue(Self, 'weight of 0 is not rejected', 'no exception', WeightErrorFrom(machine, 0.0));
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.rejected_weight_leaves_the_weight_unchanged;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 60.5;
    // set a negative weight, which should be refused
    WeightErrorFrom(machine, -10.0);
    TapAssertTrue(Self, 'rejected weight leaves the weight unchanged', 60.5, machine.Weight, 0.000001);
  finally
    machine.Free;
  end;
end;

// Task 3: Set the tare adjustment

procedure WeighingMachineTest.tare_adjustment_can_be_set_and_read;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.TareAdjustment := 10.0;
    TapAssertTrue(Self, 'tare adjustment can be set and read', 10.0, machine.TareAdjustment, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.tare_adjustment_can_be_negative;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.TareAdjustment := -10.6;
    TapAssertTrue(Self, 'tare adjustment can be negative', -10.6, machine.TareAdjustment, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.tare_adjustment_of_0;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.TareAdjustment := 0.0;
    TapAssertTrue(Self, 'tare adjustment of 0', 0.0, machine.TareAdjustment, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.each_machine_has_its_own_tare_adjustment;
var
  machine : TWeighingMachine;
  other : TWeighingMachine;
begin
  other := nil;
  machine := TWeighingMachine.Create(3);
  try
    other := TWeighingMachine.Create(3);
    machine.TareAdjustment := 2.5;
    other.TareAdjustment := 7.0;
    TapAssertTrue(Self, 'each machine has its own tare adjustment', 2.5, machine.TareAdjustment, 0.000001);
  finally
    other.Free;
    machine.Free;
  end;
end;

procedure WeighingMachineTest.default_tare_adjustment_is_5;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    TapAssertTrue(Self, 'default tare adjustment is 5', 5.0, machine.TareAdjustment, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.default_tare_adjustment_with_precision_1;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(1);
  try
    TapAssertTrue(Self, 'default tare adjustment with precision 1', 5.0, machine.TareAdjustment, 0.000001);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.default_tare_adjustment_can_be_changed;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.TareAdjustment := 1.5;
    TapAssertTrue(Self, 'default tare adjustment can be changed', 1.5, machine.TareAdjustment, 0.000001);
  finally
    machine.Free;
  end;
end;

// Task 4: Display the weight

procedure WeighingMachineTest.display_weight;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 60.567;
    machine.TareAdjustment := 10.0;
    TapAssertTrue(Self, 'display weight', '50.567 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_with_precision_1;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(1);
  try
    machine.Weight := 100.77;
    machine.TareAdjustment := 10.0;
    TapAssertTrue(Self, 'display weight with precision 1', '90.8 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_with_precision_0;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(0);
  try
    machine.Weight := 100.77;
    machine.TareAdjustment := 10.0;
    TapAssertTrue(Self, 'display weight with precision 0', '91 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_shows_trailing_zeros;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 100.77;
    machine.TareAdjustment := 10.0;
    TapAssertTrue(Self, 'display weight shows trailing zeros', '90.770 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_with_the_default_tare_adjustment;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 100.567;
    TapAssertTrue(Self, 'display weight with the default tare adjustment', '95.567 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_with_a_negative_tare_adjustment;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 100.0;
    machine.TareAdjustment := -10.567;
    TapAssertTrue(Self, 'display weight with a negative tare adjustment', '110.567 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_can_be_negative;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(3);
  try
    machine.Weight := 100.0;
    machine.TareAdjustment := 110.567;
    TapAssertTrue(Self, 'display weight can be negative', '-10.567 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

procedure WeighingMachineTest.display_weight_follows_a_new_weight;
var
  machine : TWeighingMachine;
begin
  machine := TWeighingMachine.Create(2);
  try
    machine.Weight := 20.0;
    machine.Weight := 30.25;
    TapAssertTrue(Self, 'display weight follows a new weight', '25.25 kg', machine.DisplayWeight);
  finally
    machine.Free;
  end;
end;

initialization
RegisterTest(WeighingMachineTest);

end.
