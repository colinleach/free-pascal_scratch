unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  ExercismMatrixTest = class(TTestCase)
  published
    // Task 1: Define the Exercism logo matrix
    procedure the_logo_has_11_rows;
    procedure the_logo_has_18_columns;
    procedure the_top_row_of_the_logo;
    procedure the_whole_logo;
    // Task 2: Make the logo frown
    procedure frown_the_logo;
    procedure frowning_twice_gives_the_smiling_logo;
    procedure frown_a_matrix_of_one_column;
    procedure frown_leaves_the_logo_unchanged;
    // Task 3: Put together a sticker wall
    procedure the_sticker_wall_has_23_rows;
    procedure the_sticker_wall_has_36_columns;
    procedure the_top_row_of_the_sticker_wall;
    procedure the_middle_row_is_all_dots;
    procedure the_mouths_of_the_top_stickers;
    procedure the_mouths_of_the_bottom_stickers;
    procedure the_whole_sticker_wall;
    // Task 4: Change dots to column pixel counts
    procedure count_a_triangle;
    procedure count_a_single_row;
    procedure count_a_single_column;
    procedure count_a_blank_matrix;
    procedure count_the_logo;
    procedure column_pixel_count_leaves_the_dots_unchanged;
    // Task 5: Lay the logo on its side
    procedure lay_down_two_rows;
    procedure lay_down_a_single_row;
    procedure lay_down_a_square;
    procedure lay_down_the_logo;
  end;

implementation

uses ExercismMatrix;

// The logo, made here so that the tests of tasks 2 to 5 do not depend on task 1
function TestLogo : TIntArray2D;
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

// Task 1: Define the Exercism logo matrix

procedure ExercismMatrixTest.the_logo_has_11_rows;
begin
  TapAssertTrue(Self, 'the logo has 11 rows', 11, Length(ExercismMatrix.ExercismLogo));
end;

procedure ExercismMatrixTest.the_logo_has_18_columns;
begin
  TapAssertTrue(Self, 'the logo has 18 columns', 18, Length(ExercismMatrix.ExercismLogo[0]));
end;

procedure ExercismMatrixTest.the_top_row_of_the_logo;
begin
  TapAssertTrue(Self, 'the top row of the logo', [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0], ExercismMatrix.ExercismLogo[0]);
end;

procedure ExercismMatrixTest.the_whole_logo;
begin
  TapAssertTrue(Self, 'the whole logo', TestLogo, ExercismMatrix.ExercismLogo);
end;

// Task 2: Make the logo frown

procedure ExercismMatrixTest.frown_the_logo;
begin
  TapAssertTrue(Self, 'frown the logo',
    [
      [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0]
    ],
    ExercismMatrix.Frown(TestLogo));
end;

procedure ExercismMatrixTest.frowning_twice_gives_the_smiling_logo;
begin
  TapAssertTrue(Self, 'frowning twice gives the smiling logo', TestLogo, ExercismMatrix.Frown(ExercismMatrix.Frown(TestLogo)));
end;

procedure ExercismMatrixTest.frown_a_matrix_of_one_column;
begin
  TapAssertTrue(Self, 'frown a matrix of one column', [[1], [2], [3], [4], [5], [6], [9], [8], [7], [10], [11]], ExercismMatrix.Frown([[1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11]]));
end;

procedure ExercismMatrixTest.frown_leaves_the_logo_unchanged;
var
  logo : TIntArray2D;
begin
  logo := TestLogo;
  ExercismMatrix.Frown(logo);
  TapAssertTrue(Self, 'frown leaves the logo unchanged', TestLogo, logo);
end;

// Task 3: Put together a sticker wall

procedure ExercismMatrixTest.the_sticker_wall_has_23_rows;
begin
  TapAssertTrue(Self, 'the sticker wall has 23 rows', 23, Length(ExercismMatrix.StickerWall(TestLogo)));
end;

procedure ExercismMatrixTest.the_sticker_wall_has_36_columns;
begin
  TapAssertTrue(Self, 'the sticker wall has 36 columns', 36, Length(ExercismMatrix.StickerWall(TestLogo)[0]));
end;

procedure ExercismMatrixTest.the_top_row_of_the_sticker_wall;
begin
  TapAssertTrue(Self, 'the top row of the sticker wall', [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0], ExercismMatrix.StickerWall(TestLogo)[0]);
end;

procedure ExercismMatrixTest.the_middle_row_is_all_dots;
begin
  TapAssertTrue(Self, 'the middle row is all dots', [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], ExercismMatrix.StickerWall(TestLogo)[11]);
end;

procedure ExercismMatrixTest.the_mouths_of_the_top_stickers;
begin
  TapAssertTrue(Self, 'the mouths of the top stickers', [0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0], ExercismMatrix.StickerWall(TestLogo)[6]);
end;

procedure ExercismMatrixTest.the_mouths_of_the_bottom_stickers;
begin
  TapAssertTrue(Self, 'the mouths of the bottom stickers', [0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0], ExercismMatrix.StickerWall(TestLogo)[18]);
end;

procedure ExercismMatrixTest.the_whole_sticker_wall;
begin
  TapAssertTrue(Self, 'the whole sticker wall',
    [
      [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
      [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
      [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0],
      [0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0]
    ],
    ExercismMatrix.StickerWall(TestLogo));
end;

// Task 4: Change dots to column pixel counts

procedure ExercismMatrixTest.count_a_triangle;
begin
  TapAssertTrue(Self, 'count a triangle', [[3, 0, 0], [3, 2, 0], [3, 2, 1]], ExercismMatrix.ColumnPixelCount([[1, 0, 0], [1, 1, 0], [1, 1, 1]]));
end;

procedure ExercismMatrixTest.count_a_single_row;
begin
  TapAssertTrue(Self, 'count a single row', [[1, 0, 1, 1]], ExercismMatrix.ColumnPixelCount([[1, 0, 1, 1]]));
end;

procedure ExercismMatrixTest.count_a_single_column;
begin
  TapAssertTrue(Self, 'count a single column', [[3], [3], [0], [3]], ExercismMatrix.ColumnPixelCount([[1], [1], [0], [1]]));
end;

procedure ExercismMatrixTest.count_a_blank_matrix;
begin
  TapAssertTrue(Self, 'count a blank matrix', [[0, 0], [0, 0]], ExercismMatrix.ColumnPixelCount([[0, 0], [0, 0]]));
end;

procedure ExercismMatrixTest.count_the_logo;
begin
  TapAssertTrue(Self, 'count the logo',
    [
      [0, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 0, 0],
      [0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0],
      [0, 8, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 8, 0],
      [0, 8, 0, 0, 1, 0, 2, 0, 0, 0, 0, 2, 0, 1, 0, 0, 8, 0],
      [0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [0, 8, 0, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 8, 0],
      [0, 8, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 8, 0],
      [0, 8, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 8, 0],
      [0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0],
      [0, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 0, 0]
    ],
    ExercismMatrix.ColumnPixelCount(TestLogo));
end;

procedure ExercismMatrixTest.column_pixel_count_leaves_the_dots_unchanged;
var
  dots : TIntArray2D;
begin
  dots := TestLogo;
  ExercismMatrix.ColumnPixelCount(dots);
  TapAssertTrue(Self, 'column pixel count leaves the dots unchanged', TestLogo, dots);
end;

// Task 5: Lay the logo on its side

procedure ExercismMatrixTest.lay_down_two_rows;
begin
  TapAssertTrue(Self, 'lay down two rows', [[1, 0], [0, 1], [1, 1]], ExercismMatrix.LieDown([[1, 0, 1], [0, 1, 1]]));
end;

procedure ExercismMatrixTest.lay_down_a_single_row;
begin
  TapAssertTrue(Self, 'lay down a single row', [[1], [2], [3]], ExercismMatrix.LieDown([[1, 2, 3]]));
end;

procedure ExercismMatrixTest.lay_down_a_square;
begin
  TapAssertTrue(Self, 'lay down a square', [[1, 3], [2, 4]], ExercismMatrix.LieDown([[1, 2], [3, 4]]));
end;

procedure ExercismMatrixTest.lay_down_the_logo;
begin
  TapAssertTrue(Self, 'lay down the logo',
    [
      [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0],
      [0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0],
      [0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0],
      [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
      [0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0],
      [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
    ],
    ExercismMatrix.LieDown(TestLogo));
end;

initialization
RegisterTest(ExercismMatrixTest);

end.
