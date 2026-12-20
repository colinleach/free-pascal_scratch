unit PipersPie;

{$mode ObjFPC}{$H+}

interface

function Factorial(const n : integer) : Int64;
function DoubleFactorial(const n : integer) : Int64;
function PipersPi(const maxTerm : integer) : double;

implementation

uses SysUtils;

function Factorial(const n : integer) : Int64;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := n;
end;

function DoubleFactorial(const n : integer) : Int64;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := n;
end;

function PipersPi(const maxTerm : integer) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := maxTerm;
end;

end.
