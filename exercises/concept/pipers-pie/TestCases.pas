unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  PipersPieTest = class(TTestCase)
  published
    // Task 1: Factorial
    procedure factorial_of_0;
    procedure factorial_of_1;
    procedure factorial_of_4;
    procedure factorial_of_10;
    procedure factorial_of_20;
    // Task 2: Double factorial
    procedure double_factorial_of_0;
    procedure double_factorial_of_1;
    procedure double_factorial_of_2;
    procedure double_factorial_of_5;
    procedure double_factorial_of_6;
    procedure double_factorial_of_33;
    // Task 3: Calculate pi
    procedure pi_with_1_term;
    procedure pi_with_2_terms;
    procedure pi_with_5_terms;
    procedure pi_with_10_terms;
    procedure pi_with_17_terms;
  end;

implementation

// Factorials are Int64, which TapAssertTrue cannot compare, so their tests compare them as strings.
uses SysUtils, PipersPie;

// Task 1: Factorial

procedure PipersPieTest.factorial_of_0;
begin
  TapAssertTrue(Self, 'factorial of 0', '1', IntToStr(PipersPie.Factorial(0)));
end;

procedure PipersPieTest.factorial_of_1;
begin
  TapAssertTrue(Self, 'factorial of 1', '1', IntToStr(PipersPie.Factorial(1)));
end;

procedure PipersPieTest.factorial_of_4;
begin
  TapAssertTrue(Self, 'factorial of 4', '24', IntToStr(PipersPie.Factorial(4)));
end;

procedure PipersPieTest.factorial_of_10;
begin
  TapAssertTrue(Self, 'factorial of 10', '3628800', IntToStr(PipersPie.Factorial(10)));
end;

procedure PipersPieTest.factorial_of_20;
begin
  TapAssertTrue(Self, 'factorial of 20', '2432902008176640000', IntToStr(PipersPie.Factorial(20)));
end;

// Task 2: Double factorial

procedure PipersPieTest.double_factorial_of_0;
begin
  TapAssertTrue(Self, 'double factorial of 0', '1', IntToStr(PipersPie.DoubleFactorial(0)));
end;

procedure PipersPieTest.double_factorial_of_1;
begin
  TapAssertTrue(Self, 'double factorial of 1', '1', IntToStr(PipersPie.DoubleFactorial(1)));
end;

procedure PipersPieTest.double_factorial_of_2;
begin
  TapAssertTrue(Self, 'double factorial of 2', '2', IntToStr(PipersPie.DoubleFactorial(2)));
end;

procedure PipersPieTest.double_factorial_of_5;
begin
  TapAssertTrue(Self, 'double factorial of 5', '15', IntToStr(PipersPie.DoubleFactorial(5)));
end;

procedure PipersPieTest.double_factorial_of_6;
begin
  TapAssertTrue(Self, 'double factorial of 6', '48', IntToStr(PipersPie.DoubleFactorial(6)));
end;

procedure PipersPieTest.double_factorial_of_33;
begin
  TapAssertTrue(Self, 'double factorial of 33', '6332659870762850625', IntToStr(PipersPie.DoubleFactorial(33)));
end;

// Task 3: Calculate pi

procedure PipersPieTest.pi_with_1_term;
begin
  TapAssertTrue(Self, 'pi with 1 term', 2.0, PipersPie.PipersPi(0), 1.0e-12);
end;

procedure PipersPieTest.pi_with_2_terms;
begin
  TapAssertTrue(Self, 'pi with 2 terms', 2.6666666666666665, PipersPie.PipersPi(1), 1.0e-12);
end;

procedure PipersPieTest.pi_with_5_terms;
begin
  TapAssertTrue(Self, 'pi with 5 terms', 3.098412698412698, PipersPie.PipersPi(4), 1.0e-12);
end;

procedure PipersPieTest.pi_with_10_terms;
begin
  TapAssertTrue(Self, 'pi with 10 terms', 3.140578169680336, PipersPie.PipersPi(9), 1.0e-12);
end;

procedure PipersPieTest.pi_with_17_terms;
begin
  TapAssertTrue(Self, 'pi with 17 terms', 3.1415863960370602, PipersPie.PipersPi(16), 1.0e-12);
end;

initialization
RegisterTest(PipersPieTest);

end.
