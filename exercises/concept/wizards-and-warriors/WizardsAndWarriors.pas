unit WizardsAndWarriors;

{$mode ObjFPC}{$H+}

interface

type
  TCharacter = class
  private
    // Add the fields here
  public
    constructor Create(const characterType : string);
    function ToString : string; override;
    function Vulnerable : boolean; virtual;
    function DamagePoints(const target : TCharacter) : integer; virtual; abstract;
  end;

  TWarrior = class(TCharacter)
  public
    constructor Create;
    function DamagePoints(const target : TCharacter) : integer; override;
  end;

  TWizard = class(TCharacter)
  private
    // Add the fields here
  public
    constructor Create;
    procedure PrepareSpell;
    function DamagePoints(const target : TCharacter) : integer; override;
  end;

implementation

uses SysUtils;

constructor TCharacter.Create(const characterType : string);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if characterType = '' then;
end;

function TCharacter.ToString : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := '';
end;

function TCharacter.Vulnerable : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := true;
end;

constructor TWarrior.Create;
begin
  raise ENotImplemented.Create('Please implement your solution.');
end;

function TWarrior.DamagePoints(const target : TCharacter) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Ord(target = nil);
end;

constructor TWizard.Create;
begin
  raise ENotImplemented.Create('Please implement your solution.');
end;

procedure TWizard.PrepareSpell;
begin
  raise ENotImplemented.Create('Please implement your solution.');
end;

// A wizard's damage does not depend on the target, but an override must keep
// every parameter: these directives allow the unused parameter.
{$push}{$warn 5024 off}
function TWizard.DamagePoints(const target : TCharacter) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Ord(target = nil);
end;
{$pop}

end.
