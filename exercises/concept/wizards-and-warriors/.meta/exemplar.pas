unit WizardsAndWarriors;

{$mode ObjFPC}{$H+}

interface

type
  TCharacter = class
  private
    FCharacterType : string;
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
    FSpellPrepared : boolean;
  public
    constructor Create;
    procedure PrepareSpell;
    function Vulnerable : boolean; override;
    function DamagePoints(const target : TCharacter) : integer; override;
  end;

implementation

constructor TCharacter.Create(const characterType : string);
begin
  inherited Create;
  FCharacterType := characterType;
end;

function TCharacter.ToString : string;
begin
  result := 'Character is a ' + FCharacterType;
end;

function TCharacter.Vulnerable : boolean;
begin
  result := false;
end;

constructor TWarrior.Create;
begin
  inherited Create('Warrior');
end;

function TWarrior.DamagePoints(const target : TCharacter) : integer;
begin
  if target.Vulnerable then
    result := 10
  else
    result := 6;
end;

constructor TWizard.Create;
begin
  inherited Create('Wizard');
end;

procedure TWizard.PrepareSpell;
begin
  FSpellPrepared := true;
end;

function TWizard.Vulnerable : boolean;
begin
  result := not FSpellPrepared;
end;

// A wizard's damage does not depend on the target, but an override must keep
// every parameter: these directives allow the unused parameter.
{$push}{$warn 5024 off}
function TWizard.DamagePoints(const target : TCharacter) : integer;
begin
  if FSpellPrepared then
    result := 12
  else
    result := 3;
end;
{$pop}

end.
