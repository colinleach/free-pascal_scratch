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

function ExercismLogo : TMatrix;
begin
  result := [
    [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
    [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0],
    [0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
    [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
    [0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
    [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0]
  ];
end;

function Frown(const logo : TMatrix) : TMatrix;
begin
  // A shallow copy is enough: whole rows are swapped, and no value changes.
  result := Copy(logo);
  result[6] := logo[8];
  result[8] := logo[6];
end;

function StickerWall(const logo : TMatrix) : TMatrix;
var
  sadLogo : TMatrix;
  rows, cols, row, col : integer;
begin
  rows := Length(logo);
  cols := Length(logo[0]);
  sadLogo := Frown(logo);
  result := [];
  SetLength(result, 2 * rows + 1, 2 * cols);
  for row := 0 to rows - 1 do
    for col := 0 to cols - 1 do
    begin
      result[row, col] := logo[row, col];
      result[row, col + cols] := sadLogo[row, col];
      result[row + rows + 1, col] := sadLogo[row, col];
      result[row + rows + 1, col + cols] := logo[row, col];
    end;
  for col := 0 to 2 * cols - 1 do
    result[rows, col] := 1;
end;

function ColumnPixelCount(const dots : TMatrix) : TMatrix;
var
  row, col, count : integer;
begin
  result := [];
  SetLength(result, Length(dots), Length(dots[0]));
  for col := 0 to High(dots[0]) do
  begin
    count := 0;
    for row := 0 to High(dots) do
      Inc(count, dots[row, col]);
    for row := 0 to High(dots) do
      result[row, col] := count * dots[row, col];
  end;
end;

function LieDown(const logo : TMatrix) : TMatrix;
var
  row, col : integer;
begin
  result := [];
  SetLength(result, Length(logo[0]), Length(logo));
  for row := 0 to High(logo) do
    for col := 0 to High(logo[row]) do
      result[col, row] := logo[row, col];
end;

end.
