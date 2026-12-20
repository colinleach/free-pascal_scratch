unit PipersPie;

{$mode ObjFPC}{$H+}

interface

function Factorial(const n : integer) : Int64;
function DoubleFactorial(const n : integer) : Int64;
function PipersPi(const maxTerm : integer) : double;

implementation

function Factorial(const n : integer) : Int64;
begin
  if n = 0 then
    result := 1
  else
    result := n * Factorial(n - 1);
end;

function DoubleFactorial(const n : integer) : Int64;
begin
  if n <= 1 then
    result := 1
  else
    result := n * DoubleFactorial(n - 2);
end;

// The sum of the terms of the formula for k from 0 to maxTerm
function SumOfTerms(const maxTerm : integer) : double;
begin
  if maxTerm < 0 then
    result := 0
  else
    result := Factorial(maxTerm) / DoubleFactorial(2 * maxTerm + 1) + SumOfTerms(maxTerm - 1);
end;

function PipersPi(const maxTerm : integer) : double;
begin
  result := 2 * SumOfTerms(maxTerm);
end;

end.
