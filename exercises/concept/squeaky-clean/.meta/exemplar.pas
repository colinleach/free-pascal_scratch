unit SqueakyClean;

{$mode ObjFPC}{$H+}

interface

function Transform(const c : Char) : string;
function Clean(const identifier : string) : string;
function IsClean(const identifier : string) : boolean;

implementation

function Transform(const c : Char) : string;
begin
  if c = '-' then
    result := '_'
  else if (c = ' ') or (c = #9) then
    result := ''
  else if (c >= 'A') and (c <= 'Z') then
    result := '-' + Chr(Ord(c) + 32)
  else if (c >= '0') and (c <= '9') then
    result := ''
  else
    result := c;
end;

function Clean(const identifier : string) : string;
var
  c : Char;
begin
  result := '';
  for c in identifier do
    result := result + Transform(c);
end;

function IsClean(const identifier : string) : boolean;
var
  c : Char;
begin
  result := true;
  for c in identifier do
    if not (((c >= 'a') and (c <= 'z')) or (c = '_') or (c = '-')) then
      result := false;
end;

end.
