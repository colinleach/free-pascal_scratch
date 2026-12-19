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
  result := 'You are a level ' + IntToStr(character.level) + ' ' + character.characterClass +
    ' with ' + IntToStr(character.hitPoints) + ' hit points.';
end;

function Describe(const destination : TDestination) : string;
begin
  result := 'You have arrived at ' + destination.name + ', which has ' +
    IntToStr(destination.inhabitants) + ' inhabitants.';
end;

function Describe(const travelMethod : TTravelMethod) : string;
begin
  case travelMethod of
    tmWalking: result := 'You are traveling to your destination by walking.';
    tmHorseback: result := 'You are traveling to your destination on horseback.';
  end;
end;

function Describe(const character : TCharacter; const destination : TDestination; const travelMethod : TTravelMethod) : string;
begin
  result := Describe(character) + ' ' + Describe(travelMethod) + ' ' + Describe(destination);
end;

function Describe(const character : TCharacter; const destination : TDestination) : string;
begin
  result := Describe(character, destination, tmWalking);
end;

end.
