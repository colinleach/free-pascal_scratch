unit CalculatorConundrum;

{$mode ObjFPC}{$H+}

interface

function Calculate(const operand1, operand2 : integer; const operation : string) : string;

implementation

uses SysUtils;

function Calculate(const operand1, operand2 : integer; const operation : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := operation + IntToStr(operand1 + operand2);
end;

end.
