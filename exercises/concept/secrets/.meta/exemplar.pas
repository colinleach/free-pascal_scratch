unit Secrets;

{$mode ObjFPC}{$H+}

interface

function ShiftBack(const value, amount : integer) : integer;
function SetBits(const value, mask : integer) : integer;
function FlipBits(const value, mask : integer) : integer;
function ClearBits(const value, mask : integer) : integer;
function IsBitSet(const value, position : integer) : boolean;

implementation

function ShiftBack(const value, amount : integer) : integer;
begin
  result := value shr amount;
end;

function SetBits(const value, mask : integer) : integer;
begin
  result := value or mask;
end;

function FlipBits(const value, mask : integer) : integer;
begin
  result := value xor mask;
end;

function ClearBits(const value, mask : integer) : integer;
begin
  result := value and not mask;
end;

function IsBitSet(const value, position : integer) : boolean;
begin
  result := (value and (1 shl position)) <> 0;
end;

end.
