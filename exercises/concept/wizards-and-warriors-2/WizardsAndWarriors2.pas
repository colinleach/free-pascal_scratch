unit WizardsAndWarriors2;

{$mode ObjFPC}{$H+}

interface

type
  TCharacter = record
    characterClass : string;
    level : integer;
    hitPoints : integer;
  end;

  TDestination = record
    name : string;
    inhabitants : integer;
  end;

  TTravelMethod = (tmWalking, tmHorseback);

function Describe(const character : TCharacter) : string; overload;
function Describe(const destination : TDestination) : string; overload;
function Describe(const travelMethod : TTravelMethod) : string; overload;
function Describe(const character : TCharacter; const destination : TDestination; const travelMethod : TTravelMethod) : string; overload;
function Describe(const character : TCharacter; const destination : TDestination) : string; overload;

implementation

uses SysUtils;

function Describe(const character : TCharacter) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := character.characterClass;
end;

function Describe(const destination : TDestination) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := destination.name;
end;

function Describe(const travelMethod : TTravelMethod) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := IntToStr(Ord(travelMethod));
end;

function Describe(const character : TCharacter; const destination : TDestination; const travelMethod : TTravelMethod) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := character.characterClass + destination.name + IntToStr(Ord(travelMethod));
end;

function Describe(const character : TCharacter; const destination : TDestination) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := character.characterClass + destination.name;
end;

end.
