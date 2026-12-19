unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  BirdWatcherTest = class(TTestCase)
  published
    // Task 1: Determine the total number of birds that you counted so far
    procedure total_for_one_week;
    procedure total_for_a_single_day;
    procedure total_for_no_days;
    procedure total_for_a_long_log;
    procedure total_for_two_weeks;
    // Task 2: Calculate the number of visiting birds in a specific week
    procedure birds_in_the_first_week;
    procedure birds_in_a_week_in_the_middle_of_the_log;
    procedure birds_in_the_last_week_of_the_log;
    procedure birds_in_the_only_week;
    procedure birds_in_the_second_of_two_weeks;
    procedure birds_in_a_week_after_the_end_of_the_log;
    procedure birds_in_a_week_the_log_does_not_complete;
    procedure birds_in_a_week_of_an_empty_log;
    // Task 3: Check for a day without birds
    procedure day_without_birds_in_the_middle;
    procedure no_day_without_birds;
    procedure day_without_birds_at_the_start;
    procedure day_without_birds_at_the_end;
    procedure several_days_without_birds;
    procedure no_days_at_all;
    // Task 4: Fix a counting mistake
    procedure fix_a_week_from_the_instructions;
    procedure fix_a_week_without_birds;
    procedure fix_another_week;
    procedure fix_a_week_with_the_same_count_every_day;
  end;

implementation

uses BirdWatcher;

// TapAssertTrue cannot compare a TWeek, so the tests of task 4 convert it.
function WeekToArray(const week : TWeek) : TIntArray;
begin
  result := [week[1], week[2], week[3], week[4], week[5], week[6], week[7]];
end;

// Task 1: Determine the total number of birds that you counted so far

procedure BirdWatcherTest.total_for_one_week;
begin
  TapAssertTrue(Self, 'total for one week', 30, BirdWatcher.TotalBirdCount([9, 0, 8, 4, 5, 1, 3]));
end;

procedure BirdWatcherTest.total_for_a_single_day;
begin
  TapAssertTrue(Self, 'total for a single day', 2, BirdWatcher.TotalBirdCount([2]));
end;

procedure BirdWatcherTest.total_for_no_days;
begin
  TapAssertTrue(Self, 'total for no days', 0, BirdWatcher.TotalBirdCount([]));
end;

procedure BirdWatcherTest.total_for_a_long_log;
begin
  TapAssertTrue(Self, 'total for a long log', 57, BirdWatcher.TotalBirdCount([2, 8, 4, 1, 3, 5, 0, 4, 1, 6, 0, 3, 0, 1, 5, 4, 1, 1, 2, 6]));
end;

procedure BirdWatcherTest.total_for_two_weeks;
begin
  TapAssertTrue(Self, 'total for two weeks', 34, BirdWatcher.TotalBirdCount([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1]));
end;

// Task 2: Calculate the number of visiting birds in a specific week

procedure BirdWatcherTest.birds_in_the_first_week;
begin
  TapAssertTrue(Self, 'birds in the first week', 14, BirdWatcher.BirdsInWeek([3, 0, 5, 1, 0, 4, 1, 0, 3, 4, 3, 0, 8, 0], 1));
end;

procedure BirdWatcherTest.birds_in_a_week_in_the_middle_of_the_log;
begin
  TapAssertTrue(Self, 'birds in a week in the middle of the log', 18, BirdWatcher.BirdsInWeek([4, 7, 3, 2, 1, 1, 2, 0, 2, 3, 2, 7, 1, 3, 0, 6, 5, 3, 7, 2, 3], 2));
end;

procedure BirdWatcherTest.birds_in_the_last_week_of_the_log;
begin
  TapAssertTrue(Self, 'birds in the last week of the log', 26, BirdWatcher.BirdsInWeek([4, 7, 3, 2, 1, 1, 2, 0, 2, 3, 2, 7, 1, 3, 0, 6, 5, 3, 7, 2, 3], 3));
end;

procedure BirdWatcherTest.birds_in_the_only_week;
begin
  TapAssertTrue(Self, 'birds in the only week', 12, BirdWatcher.BirdsInWeek([3, 0, 3, 3, 2, 1, 0], 1));
end;

procedure BirdWatcherTest.birds_in_the_second_of_two_weeks;
begin
  TapAssertTrue(Self, 'birds in the second of two weeks', 12, BirdWatcher.BirdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 2));
end;

procedure BirdWatcherTest.birds_in_a_week_after_the_end_of_the_log;
begin
  TapAssertTrue(Self, 'birds in a week after the end of the log', 0, BirdWatcher.BirdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 3));
end;

procedure BirdWatcherTest.birds_in_a_week_the_log_does_not_complete;
begin
  TapAssertTrue(Self, 'birds in a week the log does not complete', 0, BirdWatcher.BirdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5], 2));
end;

procedure BirdWatcherTest.birds_in_a_week_of_an_empty_log;
begin
  TapAssertTrue(Self, 'birds in a week of an empty log', 0, BirdWatcher.BirdsInWeek([], 1));
end;

// Task 3: Check for a day without birds

procedure BirdWatcherTest.day_without_birds_in_the_middle;
begin
  TapAssertTrue(Self, 'day without birds in the middle', true, BirdWatcher.HasDayWithoutBirds([2, 5, 0, 7, 4, 1]));
end;

procedure BirdWatcherTest.no_day_without_birds;
begin
  TapAssertTrue(Self, 'no day without birds', false, BirdWatcher.HasDayWithoutBirds([4, 5, 9, 10, 9, 4, 3]));
end;

procedure BirdWatcherTest.day_without_birds_at_the_start;
begin
  TapAssertTrue(Self, 'day without birds at the start', true, BirdWatcher.HasDayWithoutBirds([0, 2, 1]));
end;

procedure BirdWatcherTest.day_without_birds_at_the_end;
begin
  TapAssertTrue(Self, 'day without birds at the end', true, BirdWatcher.HasDayWithoutBirds([3, 1, 0]));
end;

procedure BirdWatcherTest.several_days_without_birds;
begin
  TapAssertTrue(Self, 'several days without birds', true, BirdWatcher.HasDayWithoutBirds([0, 0, 3, 0]));
end;

procedure BirdWatcherTest.no_days_at_all;
begin
  TapAssertTrue(Self, 'no days at all', false, BirdWatcher.HasDayWithoutBirds([]));
end;

// Task 4: Fix a counting mistake

procedure BirdWatcherTest.fix_a_week_from_the_instructions;
const
  Counts : TWeek = (2, 5, 0, 7, 4, 1, 3);
begin
  TapAssertTrue(Self, 'fix a week from the instructions', [3, 5, 1, 7, 5, 1, 4], WeekToArray(BirdWatcher.FixBirdCountLog(Counts)));
end;

procedure BirdWatcherTest.fix_a_week_without_birds;
const
  Counts : TWeek = (0, 0, 0, 0, 0, 0, 0);
begin
  TapAssertTrue(Self, 'fix a week without birds', [1, 0, 1, 0, 1, 0, 1], WeekToArray(BirdWatcher.FixBirdCountLog(Counts)));
end;

procedure BirdWatcherTest.fix_another_week;
const
  Counts : TWeek = (3, 0, 5, 1, 0, 4, 1);
begin
  TapAssertTrue(Self, 'fix another week', [4, 0, 6, 1, 1, 4, 2], WeekToArray(BirdWatcher.FixBirdCountLog(Counts)));
end;

procedure BirdWatcherTest.fix_a_week_with_the_same_count_every_day;
const
  Counts : TWeek = (9, 9, 9, 9, 9, 9, 9);
begin
  TapAssertTrue(Self, 'fix a week with the same count every day', [10, 9, 10, 9, 10, 9, 10], WeekToArray(BirdWatcher.FixBirdCountLog(Counts)));
end;

initialization
RegisterTest(BirdWatcherTest);

end.
