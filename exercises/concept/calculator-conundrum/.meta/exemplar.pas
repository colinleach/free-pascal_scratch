unit CalculatorConundrum;

{$mode ObjFPC}{$H+}

interface

function Calculate(const operand1, operand2 : integer; const operation : string) : string;

implementation

uses SysUtils;

function Calculate(const operand1, operand2 : integer; const operation : string) : string;
begin
  case operation of
    '+':
      result := Format('%d + %d = %d', [operand1, operand2, operand1 + operand2]);
    '*':
      result := Format('%d * %d = %d', [operand1, operand2, operand1 * operand2]);
    '/':
      try
        result := Format('%d / %d = %d', [operand1, operand2, operand1 div operand2]);
      except
        on EDivByZero do
          result := 'Division by zero is not allowed.';
      end;
    '':
      raise EArgumentException.Create('Operation cannot be empty');
  else
    raise EArgumentOutOfRangeException.CreateFmt('Operation ''%s'' does not exist', [operation]);
  end;
end;

end.
