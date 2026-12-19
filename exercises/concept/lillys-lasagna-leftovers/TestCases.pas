unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  LillysLasagnaLeftoversTest = class(TTestCase)
  published
    // Task 1: Allow changing the preparation time
    procedure preparation_time_for_10_layers_at_15_minutes_each;
    procedure preparation_time_for_2_layers_at_25_minutes_each;
    procedure preparation_time_for_10_layers_at_the_usual_time;
    procedure preparation_time_for_3_layers_at_the_usual_time;
    procedure preparation_time_for_no_layers;
    // Task 2: Allow changing the time in the oven
    procedure oven_time_for_a_very_short_cooking_style;
    procedure oven_time_for_a_shorter_cooking_style;
    procedure oven_time_for_the_normal_cooking_style;
    procedure oven_time_for_a_longer_cooking_style;
    procedure oven_time_for_a_very_long_cooking_style;
    procedure oven_time_with_no_cooking_style;
    procedure oven_time_with_no_cooking_style_or_parentheses;
    // Task 3: Split the leftovers
    procedure split_with_both_numbers_of_containers;
    procedure split_with_other_numbers_of_containers;
    procedure split_with_only_your_containers;
    procedure split_with_no_numbers_of_containers;
    procedure split_a_larger_weight_with_no_numbers;
    // Task 4: Share the leftovers
    procedure share_1000_grams_among_3_people;
    procedure share_750_grams_among_4_people;
    procedure share_750_grams_between_the_usual_2_people;
    procedure share_51_grams_between_the_usual_2_people;
    // Task 5: Work out the total cooking time
    procedure total_cooking_time_for_3_layers;
    procedure total_cooking_time_for_10_layers;
    procedure total_cooking_time_for_no_layers;
  end;

implementation

uses LillysLasagnaLeftovers;

// Task 1: Allow changing the preparation time

procedure LillysLasagnaLeftoversTest.preparation_time_for_10_layers_at_15_minutes_each;
begin
  TapAssertTrue(Self, 'preparation time for 10 layers at 15 minutes each', 150, LillysLasagnaLeftovers.PreparationTime(10, 15));
end;

procedure LillysLasagnaLeftoversTest.preparation_time_for_2_layers_at_25_minutes_each;
begin
  TapAssertTrue(Self, 'preparation time for 2 layers at 25 minutes each', 50, LillysLasagnaLeftovers.PreparationTime(2, 25));
end;

procedure LillysLasagnaLeftoversTest.preparation_time_for_10_layers_at_the_usual_time;
begin
  TapAssertTrue(Self, 'preparation time for 10 layers at the usual time', 190, LillysLasagnaLeftovers.PreparationTime(10));
end;

procedure LillysLasagnaLeftoversTest.preparation_time_for_3_layers_at_the_usual_time;
begin
  TapAssertTrue(Self, 'preparation time for 3 layers at the usual time', 57, LillysLasagnaLeftovers.PreparationTime(3));
end;

procedure LillysLasagnaLeftoversTest.preparation_time_for_no_layers;
begin
  TapAssertTrue(Self, 'preparation time for no layers', 0, LillysLasagnaLeftovers.PreparationTime(0));
end;

// Task 2: Allow changing the time in the oven

procedure LillysLasagnaLeftoversTest.oven_time_for_a_very_short_cooking_style;
begin
  TapAssertTrue(Self, 'oven time for a very short cooking style', 137, LillysLasagnaLeftovers.RemainingMinutesInOven('very short'));
end;

procedure LillysLasagnaLeftoversTest.oven_time_for_a_shorter_cooking_style;
begin
  TapAssertTrue(Self, 'oven time for a shorter cooking style', 237, LillysLasagnaLeftovers.RemainingMinutesInOven('shorter'));
end;

procedure LillysLasagnaLeftoversTest.oven_time_for_the_normal_cooking_style;
begin
  TapAssertTrue(Self, 'oven time for the normal cooking style', 337, LillysLasagnaLeftovers.RemainingMinutesInOven('normal'));
end;

procedure LillysLasagnaLeftoversTest.oven_time_for_a_longer_cooking_style;
begin
  TapAssertTrue(Self, 'oven time for a longer cooking style', 437, LillysLasagnaLeftovers.RemainingMinutesInOven('longer'));
end;

procedure LillysLasagnaLeftoversTest.oven_time_for_a_very_long_cooking_style;
begin
  TapAssertTrue(Self, 'oven time for a very long cooking style', 537, LillysLasagnaLeftovers.RemainingMinutesInOven('very long'));
end;

procedure LillysLasagnaLeftoversTest.oven_time_with_no_cooking_style;
begin
  TapAssertTrue(Self, 'oven time with no cooking style', 337, LillysLasagnaLeftovers.RemainingMinutesInOven());
end;

procedure LillysLasagnaLeftoversTest.oven_time_with_no_cooking_style_or_parentheses;
begin
  TapAssertTrue(Self, 'oven time with no cooking style or parentheses', 337, LillysLasagnaLeftovers.RemainingMinutesInOven);
end;

// Task 3: Split the leftovers

procedure LillysLasagnaLeftoversTest.split_with_both_numbers_of_containers;
begin
  TapAssertTrue(Self, 'split with both numbers of containers', 5, LillysLasagnaLeftovers.SplitLeftovers(20, 10, 5));
end;

procedure LillysLasagnaLeftoversTest.split_with_other_numbers_of_containers;
begin
  TapAssertTrue(Self, 'split with other numbers of containers', 4, LillysLasagnaLeftovers.SplitLeftovers(20, 4, 12));
end;

procedure LillysLasagnaLeftoversTest.split_with_only_your_containers;
begin
  TapAssertTrue(Self, 'split with only your containers', 5, LillysLasagnaLeftovers.SplitLeftovers(20, 5));
end;

procedure LillysLasagnaLeftoversTest.split_with_no_numbers_of_containers;
begin
  TapAssertTrue(Self, 'split with no numbers of containers', 0, LillysLasagnaLeftovers.SplitLeftovers(20));
end;

procedure LillysLasagnaLeftoversTest.split_a_larger_weight_with_no_numbers;
begin
  TapAssertTrue(Self, 'split a larger weight with no numbers', 30, LillysLasagnaLeftovers.SplitLeftovers(50));
end;

// Task 4: Share the leftovers

procedure LillysLasagnaLeftoversTest.share_1000_grams_among_3_people;
var
  portion, remainder : integer;
begin
  LillysLasagnaLeftovers.ShareLeftovers(1000, portion, remainder, 3);
  TapAssertTrue(Self, 'share 1000 grams among 3 people: portion', 333, portion);
  TapAssertTrue(Self, 'share 1000 grams among 3 people: remainder', 1, remainder);
end;

procedure LillysLasagnaLeftoversTest.share_750_grams_among_4_people;
var
  portion, remainder : integer;
begin
  LillysLasagnaLeftovers.ShareLeftovers(750, portion, remainder, 4);
  TapAssertTrue(Self, 'share 750 grams among 4 people: portion', 187, portion);
  TapAssertTrue(Self, 'share 750 grams among 4 people: remainder', 2, remainder);
end;

procedure LillysLasagnaLeftoversTest.share_750_grams_between_the_usual_2_people;
var
  portion, remainder : integer;
begin
  LillysLasagnaLeftovers.ShareLeftovers(750, portion, remainder);
  TapAssertTrue(Self, 'share 750 grams between the usual 2 people: portion', 375, portion);
  TapAssertTrue(Self, 'share 750 grams between the usual 2 people: remainder', 0, remainder);
end;

procedure LillysLasagnaLeftoversTest.share_51_grams_between_the_usual_2_people;
var
  portion, remainder : integer;
begin
  LillysLasagnaLeftovers.ShareLeftovers(51, portion, remainder);
  TapAssertTrue(Self, 'share 51 grams between the usual 2 people: portion', 25, portion);
  TapAssertTrue(Self, 'share 51 grams between the usual 2 people: remainder', 1, remainder);
end;

// Task 5: Work out the total cooking time

procedure LillysLasagnaLeftoversTest.total_cooking_time_for_3_layers;
begin
  TapAssertTrue(Self, 'total cooking time for 3 layers', 394, LillysLasagnaLeftovers.TotalCookingTime(3));
end;

procedure LillysLasagnaLeftoversTest.total_cooking_time_for_10_layers;
begin
  TapAssertTrue(Self, 'total cooking time for 10 layers', 527, LillysLasagnaLeftovers.TotalCookingTime(10));
end;

procedure LillysLasagnaLeftoversTest.total_cooking_time_for_no_layers;
begin
  TapAssertTrue(Self, 'total cooking time for no layers', 337, LillysLasagnaLeftovers.TotalCookingTime(0));
end;

initialization
RegisterTest(LillysLasagnaLeftoversTest);

end.
