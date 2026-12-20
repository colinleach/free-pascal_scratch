unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  ElectionDayTest = class(TTestCase)
  published
    // Task 1: Create a vote counter
    procedure new_counter_with_2_votes;
    procedure new_counter_with_no_votes;
    procedure each_new_counter_is_separate;
    // Task 2: Get the number of votes from a counter
    procedure count_of_a_nil_counter_is_0;
    procedure count_of_a_counter_to_a_variable;
    procedure count_of_a_new_counter;
    // Task 3: Increment the votes of a counter
    procedure increment_by_2;
    procedure increment_by_0;
    procedure increment_twice;
    procedure increment_a_new_counter;
    // Task 4: Create an election result
    procedure new_election_result_has_the_name;
    procedure new_election_result_has_the_votes;
    procedure each_new_election_result_is_separate;
    // Task 5: Announce the results
    procedure display_peter_with_51_votes;
    procedure display_mary_with_no_votes;
    procedure display_a_new_election_result;
    // Task 6: Swap the counters
    procedure swap_moves_the_first_counter;
    procedure swap_moves_the_second_counter;
    procedure swap_leaves_the_votes_unchanged;
    procedure swap_with_a_nil_counter;
    // Task 7: Release a counter
    procedure release_sets_the_counter_to_nil;
    procedure release_a_nil_counter;
  end;

implementation

uses ElectionDay;

// Task 1: Create a vote counter

procedure ElectionDayTest.new_counter_with_2_votes;
begin
  TapAssertTrue(Self, 'new counter with 2 votes', 2, ElectionDay.NewVoteCounter(2)^);
end;

procedure ElectionDayTest.new_counter_with_no_votes;
begin
  TapAssertTrue(Self, 'new counter with no votes', 0, ElectionDay.NewVoteCounter(0)^);
end;

procedure ElectionDayTest.each_new_counter_is_separate;
var
  first, second : PCounter;
begin
  first := ElectionDay.NewVoteCounter(5);
  second := ElectionDay.NewVoteCounter(5);
  TapAssertTrue(Self, 'each new counter is separate', true, first <> second);
end;

// Task 2: Get the number of votes from a counter

procedure ElectionDayTest.count_of_a_nil_counter_is_0;
begin
  TapAssertTrue(Self, 'count of a nil counter is 0', 0, ElectionDay.VoteCount(nil));
end;

procedure ElectionDayTest.count_of_a_counter_to_a_variable;
var
  votes : integer;
begin
  votes := 3;
  TapAssertTrue(Self, 'count of a counter to a variable', 3, ElectionDay.VoteCount(@votes));
end;

procedure ElectionDayTest.count_of_a_new_counter;
begin
  TapAssertTrue(Self, 'count of a new counter', 7, ElectionDay.VoteCount(ElectionDay.NewVoteCounter(7)));
end;

// Task 3: Increment the votes of a counter

procedure ElectionDayTest.increment_by_2;
var
  votes : integer;
begin
  votes := 3;
  ElectionDay.IncrementVoteCount(@votes, 2);
  TapAssertTrue(Self, 'increment by 2', 5, votes);
end;

procedure ElectionDayTest.increment_by_0;
var
  votes : integer;
begin
  votes := 3;
  ElectionDay.IncrementVoteCount(@votes, 0);
  TapAssertTrue(Self, 'increment by 0', 3, votes);
end;

procedure ElectionDayTest.increment_twice;
var
  votes : integer;
begin
  votes := 1;
  ElectionDay.IncrementVoteCount(@votes, 10);
  ElectionDay.IncrementVoteCount(@votes, 100);
  TapAssertTrue(Self, 'increment twice', 111, votes);
end;

procedure ElectionDayTest.increment_a_new_counter;
var
  counter : PCounter;
begin
  counter := ElectionDay.NewVoteCounter(4);
  ElectionDay.IncrementVoteCount(counter, 3);
  TapAssertTrue(Self, 'increment a new counter', 7, counter^);
end;

// Task 4: Create an election result

procedure ElectionDayTest.new_election_result_has_the_name;
begin
  TapAssertTrue(Self, 'new election result has the name', 'Peter', ElectionDay.NewElectionResult('Peter', 3)^.name);
end;

procedure ElectionDayTest.new_election_result_has_the_votes;
begin
  TapAssertTrue(Self, 'new election result has the votes', 3, ElectionDay.NewElectionResult('Peter', 3)^.votes);
end;

procedure ElectionDayTest.each_new_election_result_is_separate;
var
  first, second : PElectionResult;
begin
  first := ElectionDay.NewElectionResult('Mary', 10);
  second := ElectionDay.NewElectionResult('John', 51);
  TapAssertTrue(Self, 'each new election result is separate', 'Mary and John', first^.name + ' and ' + second^.name);
end;

// Task 5: Announce the results

procedure ElectionDayTest.display_peter_with_51_votes;
var
  election : TElectionResult;
begin
  election.name := 'Peter';
  election.votes := 51;
  TapAssertTrue(Self, 'display Peter with 51 votes', 'Peter (51)', ElectionDay.DisplayResult(@election));
end;

procedure ElectionDayTest.display_mary_with_no_votes;
var
  election : TElectionResult;
begin
  election.name := 'Mary';
  election.votes := 0;
  TapAssertTrue(Self, 'display Mary with no votes', 'Mary (0)', ElectionDay.DisplayResult(@election));
end;

procedure ElectionDayTest.display_a_new_election_result;
begin
  TapAssertTrue(Self, 'display a new election result', 'John (1234)', ElectionDay.DisplayResult(ElectionDay.NewElectionResult('John', 1234)));
end;

// Task 6: Swap the counters

procedure ElectionDayTest.swap_moves_the_first_counter;
var
  votesForMary, votesForJohn : integer;
  mary, john : PCounter;
begin
  mary := @votesForJohn;
  john := @votesForMary;
  ElectionDay.SwapCounters(mary, john);
  TapAssertTrue(Self, 'swap moves the first counter', true, mary = @votesForMary);
end;

procedure ElectionDayTest.swap_moves_the_second_counter;
var
  votesForMary, votesForJohn : integer;
  mary, john : PCounter;
begin
  mary := @votesForJohn;
  john := @votesForMary;
  ElectionDay.SwapCounters(mary, john);
  TapAssertTrue(Self, 'swap moves the second counter', true, john = @votesForJohn);
end;

procedure ElectionDayTest.swap_leaves_the_votes_unchanged;
var
  votesForMary, votesForJohn : integer;
  mary, john : PCounter;
begin
  votesForMary := 10;
  votesForJohn := 51;
  mary := @votesForJohn;
  john := @votesForMary;
  ElectionDay.SwapCounters(mary, john);
  TapAssertTrue(Self, 'swap leaves the votes unchanged', 10, votesForMary);
end;

procedure ElectionDayTest.swap_with_a_nil_counter;
var
  votes : integer;
  first, second : PCounter;
begin
  first := @votes;
  second := nil;
  ElectionDay.SwapCounters(first, second);
  TapAssertTrue(Self, 'swap with a nil counter', true, (first = nil) and (second = @votes));
end;

// Task 7: Release a counter

procedure ElectionDayTest.release_sets_the_counter_to_nil;
var
  counter : PCounter;
begin
  counter := ElectionDay.NewVoteCounter(3);
  ElectionDay.ReleaseCounter(counter);
  TapAssertTrue(Self, 'release sets the counter to nil', true, counter = nil);
end;

procedure ElectionDayTest.release_a_nil_counter;
var
  counter : PCounter;
begin
  counter := nil;
  ElectionDay.ReleaseCounter(counter);
  TapAssertTrue(Self, 'release a nil counter', true, counter = nil);
end;

initialization
RegisterTest(ElectionDayTest);

end.
