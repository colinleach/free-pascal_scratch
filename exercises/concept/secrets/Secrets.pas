unit Secrets;

{$mode ObjFPC}{$H+}

interface

function ShiftBack(const value, amount : integer) : integer;
function SetBits(const value, mask : integer) : integer;
function FlipBits(const value, mask : integer) : integer;
function ClearBits(const value, mask : integer) : integer;
function IsBitSet(const value, position : integer) : boolean;

implementation

uses SysUtils;

function ShiftBack(const value, amount : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := value + amount;
end;

function SetBits(const value, mask : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := value + mask;
end;

function FlipBits(const value, mask : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := value + mask;
end;

function ClearBits(const value, mask : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := value + mask;
end;

function IsBitSet(const value, position : integer) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := value = position;
end;

end.
