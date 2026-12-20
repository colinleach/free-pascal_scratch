unit ExercismMatrix;

{$mode ObjFPC}{$H+}

interface

type
  TMatrix = array of array of integer;

function ExercismLogo : TMatrix;
function Frown(const logo : TMatrix) : TMatrix;
function StickerWall(const logo : TMatrix) : TMatrix;
function ColumnPixelCount(const dots : TMatrix) : TMatrix;
function LieDown(const logo : TMatrix) : TMatrix;

implementation

uses SysUtils;

function ExercismLogo : TMatrix;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [];
end;

function Frown(const logo : TMatrix) : TMatrix;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := logo;
end;

function StickerWall(const logo : TMatrix) : TMatrix;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := logo;
end;

function ColumnPixelCount(const dots : TMatrix) : TMatrix;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := dots;
end;

function LieDown(const logo : TMatrix) : TMatrix;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := logo;
end;

end.
