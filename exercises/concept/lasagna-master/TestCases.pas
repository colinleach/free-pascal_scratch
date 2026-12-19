unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  LasagnaMasterTest = class(TTestCase)
  published
    // Task 1: Estimate the preparation time
    procedure preparation_time_for_many_layers;
    procedure preparation_time_for_two_layers;
    procedure preparation_time_for_three_layers;
    procedure preparation_time_at_two_minutes_per_layer;
    procedure preparation_time_for_no_layers;
    procedure preparation_time_for_six_layers;
    // Task 2: Compute the amounts of noodles and sauce needed
    procedure quantities_for_three_layers;
    procedure quantities_for_many_layers;
    procedure quantities_without_noodles;
    procedure quantities_without_sauce;
    procedure quantities_for_no_layers;
    procedure quantities_for_three_sauce_layers;
    procedure quantities_for_six_layers;
    // Task 3: Add the secret ingredient
    procedure add_marjoram_as_the_secret_ingredient;
    procedure add_kampot_pepper_as_the_secret_ingredient;
    procedure add_the_secret_ingredient_to_a_one_item_list;
    // Task 4: Scale the recipe
    procedure scale_the_recipe_for_four_portions;
    procedure scale_the_recipe_for_three_portions;
    procedure scale_the_recipe_for_one_portion;
    procedure scale_the_recipe_for_two_portions;
    procedure scale_an_empty_recipe;
    // Task 5: Plan the lasagna
    procedure plan_a_lasagna_of_three_layers;
    procedure plan_a_lasagna_of_many_layers;
    procedure plan_a_lasagna_of_no_layers;
  end;

implementation

uses LasagnaMaster;

// Compares two arrays of amounts, each to within 0.000001.
procedure AssertAmounts(const test : TTestCase; const description : string; const expected, actual : array of double);
var
  i : integer;
begin
  TapAssertTrue(test, description + ': same number of amounts', true, Length(expected) = Length(actual));
  for i := 0 to High(expected) do
    TapAssertTrue(test, description, expected[i], actual[i], 0.000001);
end;

// Task 1: Estimate the preparation time

procedure LasagnaMasterTest.preparation_time_for_many_layers;
begin
  TapAssertTrue(Self, 'preparation time for many layers', 12,
    LasagnaMaster.PreparationTime(['sauce', 'noodles', 'béchamel', 'meat', 'mozzarella', 'noodles',
      'ricotta', 'eggplant', 'béchamel', 'noodles', 'sauce', 'mozzarella'], 1));
end;

procedure LasagnaMasterTest.preparation_time_for_two_layers;
begin
  TapAssertTrue(Self, 'preparation time for two layers', 6, LasagnaMaster.PreparationTime(['sauce', 'noodles'], 3));
end;

procedure LasagnaMasterTest.preparation_time_for_three_layers;
begin
  TapAssertTrue(Self, 'preparation time for three layers', 15,
    LasagnaMaster.PreparationTime(['sauce', 'noodles', 'meat'], 5));
end;

procedure LasagnaMasterTest.preparation_time_at_two_minutes_per_layer;
begin
  TapAssertTrue(Self, 'preparation time at two minutes per layer', 4,
    LasagnaMaster.PreparationTime(['sauce', 'noodles'], 2));
end;

procedure LasagnaMasterTest.preparation_time_for_no_layers;
begin
  TapAssertTrue(Self, 'preparation time for no layers', 0, LasagnaMaster.PreparationTime([], 2));
end;

procedure LasagnaMasterTest.preparation_time_for_six_layers;
begin
  TapAssertTrue(Self, 'preparation time for six layers', 18,
    LasagnaMaster.PreparationTime(['sauce', 'noodles', 'sauce', 'meat', 'mozzarella', 'noodles'], 3));
end;

// Task 2: Compute the amounts of noodles and sauce needed

procedure LasagnaMasterTest.quantities_for_three_layers;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities(['noodles', 'sauce', 'noodles'], noodles, sauce);
  TapAssertTrue(Self, 'noodles for three layers', 100, noodles);
  TapAssertTrue(Self, 'sauce for three layers', 0.2, sauce, 0.000001);
end;

procedure LasagnaMasterTest.quantities_for_many_layers;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities(['sauce', 'noodles', 'béchamel', 'meat', 'mozzarella', 'noodles',
    'ricotta', 'eggplant', 'béchamel', 'noodles', 'sauce', 'mozzarella'], noodles, sauce);
  TapAssertTrue(Self, 'noodles for many layers', 150, noodles);
  TapAssertTrue(Self, 'sauce for many layers', 0.4, sauce, 0.000001);
end;

procedure LasagnaMasterTest.quantities_without_noodles;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities(['sauce', 'meat', 'mozzarella', 'sauce', 'mozzarella'], noodles, sauce);
  TapAssertTrue(Self, 'noodles for a lasagna without noodles', 0, noodles);
  TapAssertTrue(Self, 'sauce for a lasagna without noodles', 0.4, sauce, 0.000001);
end;

procedure LasagnaMasterTest.quantities_without_sauce;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities(['noodles', 'meat', 'mozzarella', 'noodles', 'mozzarella'], noodles, sauce);
  TapAssertTrue(Self, 'noodles for a lasagna without sauce', 100, noodles);
  TapAssertTrue(Self, 'sauce for a lasagna without sauce', 0.0, sauce, 0.000001);
end;

procedure LasagnaMasterTest.quantities_for_no_layers;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities([], noodles, sauce);
  TapAssertTrue(Self, 'noodles for no layers', 0, noodles);
  TapAssertTrue(Self, 'sauce for no layers', 0.0, sauce, 0.000001);
end;

procedure LasagnaMasterTest.quantities_for_three_sauce_layers;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities(['sauce', 'noodles', 'sauce', 'noodles', 'sauce'], noodles, sauce);
  TapAssertTrue(Self, 'noodles for three sauce layers', 100, noodles);
  TapAssertTrue(Self, 'sauce for three sauce layers', 0.6, sauce, 0.000001);
end;

procedure LasagnaMasterTest.quantities_for_six_layers;
var
  noodles : integer;
  sauce : double;
begin
  LasagnaMaster.Quantities(['sauce', 'noodles', 'sauce', 'meat', 'mozzarella', 'noodles'], noodles, sauce);
  TapAssertTrue(Self, 'noodles for six layers', 100, noodles);
  TapAssertTrue(Self, 'sauce for six layers', 0.4, sauce, 0.000001);
end;

// Task 3: Add the secret ingredient

procedure LasagnaMasterTest.add_marjoram_as_the_secret_ingredient;
var
  myList : TStrArray;
begin
  myList := ['sauce', 'noodles', 'meat', 'tomatoes', '?'];
  LasagnaMaster.AddSecretIngredient(['sauce', 'noodles', 'béchamel', 'marjoram'], myList);
  TapAssertTrue(Self, 'add marjoram as the secret ingredient',
    ['sauce', 'noodles', 'meat', 'tomatoes', 'marjoram'], myList);
end;

procedure LasagnaMasterTest.add_kampot_pepper_as_the_secret_ingredient;
var
  myList : TStrArray;
begin
  myList := ['noodles', 'meat', 'sauce', 'mozzarella', '?'];
  LasagnaMaster.AddSecretIngredient(['noodles', 'sauce', 'mozzarella', 'kampot pepper'], myList);
  TapAssertTrue(Self, 'add kampot pepper as the secret ingredient',
    ['noodles', 'meat', 'sauce', 'mozzarella', 'kampot pepper'], myList);
end;

procedure LasagnaMasterTest.add_the_secret_ingredient_to_a_one_item_list;
var
  myList : TStrArray;
begin
  myList := ['?'];
  LasagnaMaster.AddSecretIngredient(['basil'], myList);
  TapAssertTrue(Self, 'add the secret ingredient to a one-item list', ['basil'], myList);
end;

// Task 4: Scale the recipe

procedure LasagnaMasterTest.scale_the_recipe_for_four_portions;
var
  scaled : array of double;
begin
  scaled := [0, 0, 0];
  LasagnaMaster.ScaleRecipe([1.2, 3.6, 10.5], 4, scaled);
  AssertAmounts(Self, 'scale the recipe for four portions', [2.4, 7.2, 21.0], scaled);
end;

procedure LasagnaMasterTest.scale_the_recipe_for_three_portions;
var
  scaled : array of double;
begin
  scaled := [0, 0, 0, 0, 0, 0];
  LasagnaMaster.ScaleRecipe([0.6, 3.0, 0.5, 0.5, 1.0, 1.25], 3, scaled);
  AssertAmounts(Self, 'scale the recipe for three portions', [0.9, 4.5, 0.75, 0.75, 1.5, 1.875], scaled);
end;

procedure LasagnaMasterTest.scale_the_recipe_for_one_portion;
var
  scaled : array of double;
begin
  scaled := [0, 0, 0, 0, 0, 0];
  LasagnaMaster.ScaleRecipe([0.5, 2.5, 3.0, 0.5, 1.0, 1.25], 1, scaled);
  AssertAmounts(Self, 'scale the recipe for one portion', [0.25, 1.25, 1.5, 0.25, 0.5, 0.625], scaled);
end;

procedure LasagnaMasterTest.scale_the_recipe_for_two_portions;
var
  scaled : array of double;
begin
  scaled := [0, 0];
  LasagnaMaster.ScaleRecipe([1.5, 0.25], 2, scaled);
  AssertAmounts(Self, 'scale the recipe for two portions', [1.5, 0.25], scaled);
end;

procedure LasagnaMasterTest.scale_an_empty_recipe;
var
  scaled : array of double;
begin
  scaled := [];
  LasagnaMaster.ScaleRecipe([], 4, scaled);
  AssertAmounts(Self, 'scale an empty recipe', [], scaled);
end;

// Task 5: Plan the lasagna

procedure LasagnaMasterTest.plan_a_lasagna_of_three_layers;
var
  prepTime, noodles : integer;
  sauce : double;
begin
  LasagnaMaster.PlanLasagna(['noodles', 'sauce', 'noodles'], prepTime, noodles, sauce);
  TapAssertTrue(Self, 'preparation time for a plan of three layers', 6, prepTime);
  TapAssertTrue(Self, 'noodles for a plan of three layers', 100, noodles);
  TapAssertTrue(Self, 'sauce for a plan of three layers', 0.2, sauce, 0.000001);
end;

procedure LasagnaMasterTest.plan_a_lasagna_of_many_layers;
var
  prepTime, noodles : integer;
  sauce : double;
begin
  LasagnaMaster.PlanLasagna(['sauce', 'noodles', 'béchamel', 'meat', 'mozzarella', 'noodles',
    'ricotta', 'eggplant', 'béchamel', 'noodles', 'sauce', 'mozzarella'], prepTime, noodles, sauce);
  TapAssertTrue(Self, 'preparation time for a plan of many layers', 24, prepTime);
  TapAssertTrue(Self, 'noodles for a plan of many layers', 150, noodles);
  TapAssertTrue(Self, 'sauce for a plan of many layers', 0.4, sauce, 0.000001);
end;

procedure LasagnaMasterTest.plan_a_lasagna_of_no_layers;
var
  prepTime, noodles : integer;
  sauce : double;
begin
  LasagnaMaster.PlanLasagna([], prepTime, noodles, sauce);
  TapAssertTrue(Self, 'preparation time for a plan of no layers', 0, prepTime);
  TapAssertTrue(Self, 'noodles for a plan of no layers', 0, noodles);
  TapAssertTrue(Self, 'sauce for a plan of no layers', 0.0, sauce, 0.000001);
end;

initialization
RegisterTest(LasagnaMasterTest);

end.
