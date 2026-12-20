# Instructions

A local school near you has a very active students' association.
The association is run by a president, and every two years the students elect a new one.

For this year's election, the school wants a new digital system to count the votes, and it needs your help to build it.
The system keeps track of votes through pointers, so that different parts of it can share the same counts.

The unit `ElectionDay` already declares these types:

```pascal
type
  PCounter = ^integer;

  TElectionResult = record
    name : string;
    votes : integer;
  end;

  PElectionResult = ^TElectionResult;
```

## 1. Create a vote counter

A vote counter keeps track of the votes of one candidate.

Complete the `NewVoteCounter` function, which takes an `integer`, `initialVotes`, and returns a pointer to a new `integer` that holds that number of votes, a `PCounter`.
Each call must create a new counter, with a value of its own.

```pascal
counter := NewVoteCounter(2);
counter^
// => 2
```

## 2. Get the number of votes from a counter

Complete the `VoteCount` function, which takes a `PCounter`, `counter`, and returns the number of votes it points to, an `integer`.
A counter that is `nil` has no votes, so the function returns `0` for it.

```pascal
VoteCount(nil)
// => 0

votes := 3;
VoteCount(@votes)
// => 3
```

## 3. Increment the votes of a counter

It is finally time to count the votes.

Complete the `IncrementVoteCount` procedure, which takes a `PCounter`, `counter`, and an `integer`, `increment`, and adds `increment` to the votes that the counter points to.
The counter is never `nil`.

```pascal
votes := 3;
IncrementVoteCount(@votes, 2);
votes
// => 5
```

## 4. Create an election result

With all the votes counted, each candidate's name needs to go with their votes.

Complete the `NewElectionResult` function, which takes a `string`, `name`, and an `integer`, `votes`, and returns a pointer to a new `TElectionResult` with that name and those votes, a `PElectionResult`.

```pascal
election := NewElectionResult('Peter', 3);
election^.name
// => 'Peter'
election^.votes
// => 3
```

## 5. Announce the results

The new president is announced on the school's digital message boards.
The message shows the name of the candidate and their votes, in the format `<name> (<votes>)`, such as `'Peter (51)'`.

Complete the `DisplayResult` function, which takes a `PElectionResult`, `election`, and returns the message, a `string`.
The election result is never `nil`.

```pascal
election := NewElectionResult('Peter', 51);
DisplayResult(election)
// => 'Peter (51)'
```

## 6. Swap the counters

During the recount, it turns out that two counters were mixed up: the counter for one candidate points to the other candidate's votes.

Complete the `SwapCounters` procedure, which takes two `PCounter` variables, `first` and `second`, and swaps what they point to.
The votes themselves must not change: only the counters move.
Either counter may be `nil`.

```pascal
votesForMary := 10;
votesForJohn := 51;
mary := @votesForJohn;
john := @votesForMary;
SwapCounters(mary, john);
mary^
// => 10
mary = @votesForMary
// => true
```

## 7. Release a counter

After the election, the counters made by `NewVoteCounter` are no longer needed, and their memory should be freed.

Complete the `ReleaseCounter` procedure, which takes a `PCounter` variable, `counter`, frees the value it points to, and sets the counter to `nil`, so that it cannot be used by mistake.
The counter is either `nil`, when there is nothing to free, or a counter made by `NewVoteCounter`.

```pascal
counter := NewVoteCounter(3);
ReleaseCounter(counter);
counter = nil
// => true
```
