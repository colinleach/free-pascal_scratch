unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  CalculatorConundrumTest = class(TTestCase)
  published
    // Task 1: Implement the calculator operations
    procedure addition;
    procedure addition_with_a_negative_number;
    procedure multiplication;
    procedure multiplication_by_0;
    procedure division;
    procedure division_drops_the_remainder;
    procedure division_of_a_negative_number;
    // Task 2: Handle illegal operations
    procedure subtraction_is_not_an_operation;
    procedure percent_is_not_an_operation;
    procedure a_word_is_not_an_operation;
    procedure an_empty_operation;
    // Task 3: Handle errors when dividing by zero
    procedure division_by_zero;
    procedure zero_divided_by_zero;
    procedure zero_divided_by_a_number;
    procedure an_empty_operation_with_a_zero;
    procedure an_unknown_operation_with_a_zero;
  end;

implementation

uses SysUtils, CalculatorConundrum;

// The class and message of the exception that Calculate raises, or 'no exception'.
function ExceptionFrom(const operand1, operand2 : integer; const operation : string) : string;
begin
  result := 'no exception';
  try
    CalculatorConundrum.Calculate(operand1, operand2, operation);
  except
    on E : ENotImplemented do
      raise;
    on E : Exception do
      result := E.ClassName + ': ' + E.Message;
  end;
end;

// Task 1: Implement the calculator operations

procedure CalculatorConundrumTest.addition;
begin
  TapAssertTrue(Self, 'addition', '16 + 51 = 67', CalculatorConundrum.Calculate(16, 51, '+'));
end;

procedure CalculatorConundrumTest.addition_with_a_negative_number;
begin
  TapAssertTrue(Self, 'addition with a negative number', '-5 + 3 = -2', CalculatorConundrum.Calculate(-5, 3, '+'));
end;

procedure CalculatorConundrumTest.multiplication;
begin
  TapAssertTrue(Self, 'multiplication', '32 * 6 = 192', CalculatorConundrum.Calculate(32, 6, '*'));
end;

procedure CalculatorConundrumTest.multiplication_by_0;
begin
  TapAssertTrue(Self, 'multiplication by 0', '7 * 0 = 0', CalculatorConundrum.Calculate(7, 0, '*'));
end;

procedure CalculatorConundrumTest.division;
begin
  TapAssertTrue(Self, 'division', '512 / 4 = 128', CalculatorConundrum.Calculate(512, 4, '/'));
end;

procedure CalculatorConundrumTest.division_drops_the_remainder;
begin
  TapAssertTrue(Self, 'division drops the remainder', '7 / 2 = 3', CalculatorConundrum.Calculate(7, 2, '/'));
end;

procedure CalculatorConundrumTest.division_of_a_negative_number;
begin
  TapAssertTrue(Self, 'division of a negative number', '-7 / 2 = -3', CalculatorConundrum.Calculate(-7, 2, '/'));
end;

// Task 2: Handle illegal operations

procedure CalculatorConundrumTest.subtraction_is_not_an_operation;
begin
  TapAssertTrue(Self, 'subtraction is not an operation', 'EArgumentOutOfRangeException: Operation ''-'' does not exist', ExceptionFrom(100, 10, '-'));
end;

procedure CalculatorConundrumTest.percent_is_not_an_operation;
begin
  TapAssertTrue(Self, 'percent is not an operation', 'EArgumentOutOfRangeException: Operation ''%'' does not exist', ExceptionFrom(100, 10, '%'));
end;

procedure CalculatorConundrumTest.a_word_is_not_an_operation;
begin
  TapAssertTrue(Self, 'a word is not an operation', 'EArgumentOutOfRangeException: Operation ''plus'' does not exist', ExceptionFrom(1, 2, 'plus'));
end;

procedure CalculatorConundrumTest.an_empty_operation;
begin
  TapAssertTrue(Self, 'an empty operation', 'EArgumentException: Operation cannot be empty', ExceptionFrom(8, 2, ''));
end;

// Task 3: Handle errors when dividing by zero

procedure CalculatorConundrumTest.division_by_zero;
begin
  TapAssertTrue(Self, 'division by zero', 'Division by zero is not allowed.', CalculatorConundrum.Calculate(512, 0, '/'));
end;

procedure CalculatorConundrumTest.zero_divided_by_zero;
begin
  TapAssertTrue(Self, 'zero divided by zero', 'Division by zero is not allowed.', CalculatorConundrum.Calculate(0, 0, '/'));
end;

procedure CalculatorConundrumTest.zero_divided_by_a_number;
begin
  TapAssertTrue(Self, 'zero divided by a number', '0 / 5 = 0', CalculatorConundrum.Calculate(0, 5, '/'));
end;

procedure CalculatorConundrumTest.an_empty_operation_with_a_zero;
begin
  TapAssertTrue(Self, 'an empty operation with a zero', 'EArgumentException: Operation cannot be empty', ExceptionFrom(8, 0, ''));
end;

procedure CalculatorConundrumTest.an_unknown_operation_with_a_zero;
begin
  TapAssertTrue(Self, 'an unknown operation with a zero', 'EArgumentOutOfRangeException: Operation ''-'' does not exist', ExceptionFrom(8, 0, '-'));
end;

initialization
RegisterTest(CalculatorConundrumTest);

end.
