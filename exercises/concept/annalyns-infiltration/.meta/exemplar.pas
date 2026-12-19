unit AnnalynsInfiltration;

{$mode ObjFPC}{$H+}

interface

function CanFastAttack(const knightIsAwake : boolean) : boolean;
function CanSpy(const knightIsAwake, archerIsAwake, prisonerIsAwake : boolean) : boolean;
function CanSignalPrisoner(const archerIsAwake, prisonerIsAwake : boolean) : boolean;
function CanFreePrisoner(const knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent : boolean) : boolean;

implementation

function CanFastAttack(const knightIsAwake : boolean) : boolean;
begin
  result := not knightIsAwake;
end;

function CanSpy(const knightIsAwake, archerIsAwake, prisonerIsAwake : boolean) : boolean;
begin
  result := knightIsAwake or archerIsAwake or prisonerIsAwake;
end;

function CanSignalPrisoner(const archerIsAwake, prisonerIsAwake : boolean) : boolean;
begin
  result := prisonerIsAwake and not archerIsAwake;
end;

function CanFreePrisoner(const knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent : boolean) : boolean;
begin
  result := (petDogIsPresent and not archerIsAwake)
    or (prisonerIsAwake and not knightIsAwake and not archerIsAwake);
end;

end.
