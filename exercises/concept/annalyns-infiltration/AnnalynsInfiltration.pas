unit AnnalynsInfiltration;

{$mode ObjFPC}{$H+}

interface

function CanFastAttack(const knightIsAwake : boolean) : boolean;
function CanSpy(const knightIsAwake, archerIsAwake, prisonerIsAwake : boolean) : boolean;
function CanSignalPrisoner(const archerIsAwake, prisonerIsAwake : boolean) : boolean;
function CanFreePrisoner(const knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent : boolean) : boolean;

implementation

uses SysUtils;

function CanFastAttack(const knightIsAwake : boolean) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := knightIsAwake;
end;

function CanSpy(const knightIsAwake, archerIsAwake, prisonerIsAwake : boolean) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := knightIsAwake xor archerIsAwake xor prisonerIsAwake;
end;

function CanSignalPrisoner(const archerIsAwake, prisonerIsAwake : boolean) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := archerIsAwake xor prisonerIsAwake;
end;

function CanFreePrisoner(const knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent : boolean) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := knightIsAwake xor archerIsAwake xor prisonerIsAwake xor petDogIsPresent;
end;

end.
