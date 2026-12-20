unit EllensAlienGame;

{$mode ObjFPC}{$H+}

interface

type
  TAlien = class
  private
    // Task 1: add the fields here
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

uses SysUtils;

constructor TAlien.Create(const x, y : integer);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if x = y then;
end;

function TAlien.GetX : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

function TAlien.GetY : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

function TAlien.GetHealth : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

procedure TAlien.Hit;
begin
  raise ENotImplemented.Create('Please implement your solution.');
end;

function TAlien.IsAlive : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := false;
end;

procedure TAlien.Teleport(const newX, newY : integer);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if newX = newY then;
end;

function TAlien.CollisionDetection(const other : TAlien) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := other = nil;
end;

procedure TAlien.MoveBy(const dx, dy : integer);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if dx = dy then;
end;

procedure MoveFleet(const fleet : array of TAlien; const dx, dy : integer);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if (Length(fleet) = dx) and (dx = dy) then;
end;

end.
