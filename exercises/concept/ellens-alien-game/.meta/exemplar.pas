unit EllensAlienGame;

{$mode ObjFPC}{$H+}

interface

type
  TAlien = class
  private
    FX : integer;
    FY : integer;
    FHealth : integer;
  public
    constructor Create(const x, y : integer);
    function GetX : integer;
    function GetY : integer;
    function GetHealth : integer;
    procedure Hit;
    function IsAlive : boolean;
    procedure Teleport(const newX, newY : integer);
    function CollisionDetection(const other : TAlien) : boolean;
    procedure MoveBy(const dx, dy : integer);
  end;

procedure MoveFleet(const fleet : array of TAlien; const dx, dy : integer);

implementation

constructor TAlien.Create(const x, y : integer);
begin
  inherited Create;
  FX := x;
  FY := y;
  FHealth := 3;
end;

function TAlien.GetX : integer;
begin
  result := FX;
end;

function TAlien.GetY : integer;
begin
  result := FY;
end;

function TAlien.GetHealth : integer;
begin
  result := FHealth;
end;

procedure TAlien.Hit;
begin
  if FHealth > 0 then
    FHealth := FHealth - 1;
end;

function TAlien.IsAlive : boolean;
begin
  result := FHealth > 0;
end;

procedure TAlien.Teleport(const newX, newY : integer);
begin
  FX := newX;
  FY := newY;
end;

function TAlien.CollisionDetection(const other : TAlien) : boolean;
begin
  result := (FX = other.FX) and (FY = other.FY);
end;

procedure TAlien.MoveBy(const dx, dy : integer);
begin
  FX := FX + dx;
  FY := FY + dy;
end;

procedure MoveFleet(const fleet : array of TAlien; const dx, dy : integer);
var
  alien : TAlien;
begin
  for alien in fleet do
    alien.MoveBy(dx, dy);
end;

end.
