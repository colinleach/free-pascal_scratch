unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  CheeseClubTest = class(TTestCase)
  published
    // Task 1: Classify customers
    procedure every_rating_is_positive;
    procedure one_rating_is_not_positive;
    procedure every_is_true_for_no_ratings;
    procedure every_rating_is_five;
    procedure not_every_rating_is_five;
    procedure emphatic_with_ones_and_fives;
    procedure not_emphatic_with_middle_ratings;
    procedure not_emphatic_with_one_middle_rating;
    procedure emphatic_with_only_ones;
    procedure not_emphatic_with_a_single_four;
    // Task 2: Pick out the emphatic customers
    procedure keep_customers_with_two_ratings;
    procedure keep_customers_who_like_the_first_cheese;
    procedure keep_no_customers;
    procedure filter_no_customers;
    procedure pick_out_two_emphatic_customers;
    procedure no_emphatic_customers;
    procedure every_customer_is_emphatic;
    // Task 3: Change ratings to binary
    procedure double_each_rating;
    procedure negate_each_rating;
    procedure map_no_ratings;
    procedure map_leaves_the_ratings_unchanged;
    procedure change_ratings_to_binary;
    procedure change_only_fives_to_binary;
    procedure change_a_single_one_to_binary;
    procedure to_binary_leaves_the_ratings_unchanged;
    // Task 4: Make a matrix of ratings
    procedure make_a_matrix_of_two_customers;
    procedure make_a_matrix_of_one_customer;
    procedure make_a_matrix_of_three_customers;
    procedure make_a_matrix_of_no_customers;
  end;

implementation

uses CheeseClub;

// Routines that the tests pass to Every, Filter and Map

function IsPositive(const rating : integer) : boolean;
begin
  result := rating > 0;
end;

function IsFive(const rating : integer) : boolean;
begin
  result := rating = 5;
end;

function HasTwoRatings(const ratings : TRatings) : boolean;
begin
  result := Length(ratings) = 2;
end;

function LikesFirstCheese(const ratings : TRatings) : boolean;
begin
  result := ratings[0] >= 4;
end;

function Doubled(const rating : integer) : integer;
begin
  result := 2 * rating;
end;

function Negated(const rating : integer) : integer;
begin
  result := -rating;
end;

// Task 1: Classify customers

procedure CheeseClubTest.every_rating_is_positive;
begin
  TapAssertTrue(Self, 'every rating is positive', true, CheeseClub.Every([2, 3, 4], @IsPositive));
end;

procedure CheeseClubTest.one_rating_is_not_positive;
begin
  TapAssertTrue(Self, 'one rating is not positive', false, CheeseClub.Every([2, 0, 4], @IsPositive));
end;

procedure CheeseClubTest.every_is_true_for_no_ratings;
begin
  TapAssertTrue(Self, 'every is true for no ratings', true, CheeseClub.Every([], @IsPositive));
end;

procedure CheeseClubTest.every_rating_is_five;
begin
  TapAssertTrue(Self, 'every rating is five', true, CheeseClub.Every([5, 5, 5], @IsFive));
end;

procedure CheeseClubTest.not_every_rating_is_five;
begin
  TapAssertTrue(Self, 'not every rating is five', false, CheeseClub.Every([5, 4, 5], @IsFive));
end;

procedure CheeseClubTest.emphatic_with_ones_and_fives;
begin
  TapAssertTrue(Self, 'emphatic with ones and fives', true, CheeseClub.IsEmphatic([1, 5, 5, 1, 5]));
end;

procedure CheeseClubTest.not_emphatic_with_middle_ratings;
begin
  TapAssertTrue(Self, 'not emphatic with middle ratings', false, CheeseClub.IsEmphatic([2, 3, 4, 4, 1]));
end;

procedure CheeseClubTest.not_emphatic_with_one_middle_rating;
begin
  TapAssertTrue(Self, 'not emphatic with one middle rating', false, CheeseClub.IsEmphatic([1, 5, 3, 5, 1]));
end;

procedure CheeseClubTest.emphatic_with_only_ones;
begin
  TapAssertTrue(Self, 'emphatic with only ones', true, CheeseClub.IsEmphatic([1, 1, 1]));
end;

procedure CheeseClubTest.not_emphatic_with_a_single_four;
begin
  TapAssertTrue(Self, 'not emphatic with a single four', false, CheeseClub.IsEmphatic([4]));
end;

// Task 2: Pick out the emphatic customers

procedure CheeseClubTest.keep_customers_with_two_ratings;
begin
  TapAssertTrue(Self, 'keep customers with two ratings', [[1, 2], [4, 5]], CheeseClub.Filter([[1, 2], [3], [4, 5]], @HasTwoRatings));
end;

procedure CheeseClubTest.keep_customers_who_like_the_first_cheese;
begin
  TapAssertTrue(Self, 'keep customers who like the first cheese', [[5, 1], [4, 4]], CheeseClub.Filter([[5, 1], [2, 5], [4, 4]], @LikesFirstCheese));
end;

procedure CheeseClubTest.keep_no_customers;
begin
  TapAssertTrue(Self, 'keep no customers', [], CheeseClub.Filter([[1], [2, 3, 4]], @HasTwoRatings));
end;

procedure CheeseClubTest.filter_no_customers;
begin
  TapAssertTrue(Self, 'filter no customers', [], CheeseClub.Filter([], @HasTwoRatings));
end;

procedure CheeseClubTest.pick_out_two_emphatic_customers;
begin
  TapAssertTrue(Self, 'pick out two emphatic customers', [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]], CheeseClub.Emphatics([[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]]));
end;

procedure CheeseClubTest.no_emphatic_customers;
begin
  TapAssertTrue(Self, 'no emphatic customers', [], CheeseClub.Emphatics([[2, 3, 5, 1, 1], [4, 5, 5, 3, 2]]));
end;

procedure CheeseClubTest.every_customer_is_emphatic;
begin
  TapAssertTrue(Self, 'every customer is emphatic', [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]], CheeseClub.Emphatics([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]));
end;

// Task 3: Change ratings to binary

procedure CheeseClubTest.double_each_rating;
begin
  TapAssertTrue(Self, 'double each rating', [2, 4, 6], CheeseClub.Map([1, 2, 3], @Doubled));
end;

procedure CheeseClubTest.negate_each_rating;
begin
  TapAssertTrue(Self, 'negate each rating', [-4, -1], CheeseClub.Map([4, 1], @Negated));
end;

procedure CheeseClubTest.map_no_ratings;
begin
  TapAssertTrue(Self, 'map no ratings', [], CheeseClub.Map([], @Doubled));
end;

procedure CheeseClubTest.map_leaves_the_ratings_unchanged;
var
  ratings : TRatings;
begin
  ratings := [1, 5, 5];
  CheeseClub.Map(ratings, @Doubled);
  TapAssertTrue(Self, 'map leaves the ratings unchanged', [1, 5, 5], ratings);
end;

procedure CheeseClubTest.change_ratings_to_binary;
begin
  TapAssertTrue(Self, 'change ratings to binary', [0, 0, 1, 1, 0], CheeseClub.ToBinary([1, 1, 5, 5, 1]));
end;

procedure CheeseClubTest.change_only_fives_to_binary;
begin
  TapAssertTrue(Self, 'change only fives to binary', [1, 1, 1], CheeseClub.ToBinary([5, 5, 5]));
end;

procedure CheeseClubTest.change_a_single_one_to_binary;
begin
  TapAssertTrue(Self, 'change a single one to binary', [0], CheeseClub.ToBinary([1]));
end;

procedure CheeseClubTest.to_binary_leaves_the_ratings_unchanged;
var
  ratings : TRatings;
begin
  ratings := [1, 5, 5];
  CheeseClub.ToBinary(ratings);
  TapAssertTrue(Self, 'to binary leaves the ratings unchanged', [1, 5, 5], ratings);
end;

// Task 4: Make a matrix of ratings

procedure CheeseClubTest.make_a_matrix_of_two_customers;
begin
  TapAssertTrue(Self, 'make a matrix of two customers', [[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]], CheeseClub.ToBinaryMatrix([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]));
end;

procedure CheeseClubTest.make_a_matrix_of_one_customer;
begin
  TapAssertTrue(Self, 'make a matrix of one customer', [[1, 0, 1]], CheeseClub.ToBinaryMatrix([[5, 1, 5]]));
end;

procedure CheeseClubTest.make_a_matrix_of_three_customers;
begin
  TapAssertTrue(Self, 'make a matrix of three customers', [[0, 1], [1, 1], [0, 0]], CheeseClub.ToBinaryMatrix([[1, 5], [5, 5], [1, 1]]));
end;

procedure CheeseClubTest.make_a_matrix_of_no_customers;
begin
  TapAssertTrue(Self, 'make a matrix of no customers', [], CheeseClub.ToBinaryMatrix([]));
end;

initialization
RegisterTest(CheeseClubTest);

end.
