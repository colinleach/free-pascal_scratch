unit SqueakyClean;

{$mode ObjFPC}{$H+}

interface

function Transform(const c : Char) : string;
function Clean(const identifier : string) : string;
function IsClean(const identifier : string) : boolean;

implementation

uses SysUtils;

function Transform(const c : Char) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := c + c;
end;

function Clean(const identifier : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := identifier;
end;

function IsClean(const identifier : string) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := identifier = '';
end;

end.
