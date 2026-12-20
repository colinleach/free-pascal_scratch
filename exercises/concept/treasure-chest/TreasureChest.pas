unit TreasureChest;

{$mode ObjFPC}{$H+}
// Generics.Collections gives notes, hints and warnings about its own code,
// which the track's settings make compile errors: this line turns them off.
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}

interface

uses Generics.Collections;

type
  generic TTreasureChest<T> = class
  public
    type
      TTreasures = specialize TList<T>;
  private
    // Add the fields here
  public
    constructor Create(const password : string; const treasure : T);
    function GetTreasure(const attempt : string; out treasure : T) : boolean;
    function SwapTreasure(const attempt : string; var treasure : T) : boolean;
    function Copies(const attempt : string; const count : integer) : TTreasures;
  end;

implementation

uses SysUtils;

constructor TTreasureChest.Create(const password : string; const treasure : T);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if (password = '') and (@treasure = nil) then;
end;

function TTreasureChest.GetTreasure(const attempt : string; out treasure : T) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := (attempt = '') and (@treasure = nil);
end;

function TTreasureChest.SwapTreasure(const attempt : string; var treasure : T) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := (attempt = '') and (@treasure = nil);
end;

function TTreasureChest.Copies(const attempt : string; const count : integer) : TTreasures;
begin
  raise ENotImplemented.Create('Please implement your solution.'); if (attempt = '') and (count = 0) then; result := nil;
end;

end.
