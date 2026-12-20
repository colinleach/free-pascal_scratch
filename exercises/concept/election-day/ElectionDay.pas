unit ElectionDay;

{$mode ObjFPC}{$H+}

interface

type
  PCounter = ^integer;

  TElectionResult = record
    name : string;
    votes : integer;
  end;

  PElectionResult = ^TElectionResult;

function NewVoteCounter(const initialVotes : integer) : PCounter;
function VoteCount(const counter : PCounter) : integer;
procedure IncrementVoteCount(const counter : PCounter; const increment : integer);
function NewElectionResult(const name : string; const votes : integer) : PElectionResult;
function DisplayResult(const election : PElectionResult) : string;
procedure SwapCounters(var first, second : PCounter);
procedure ReleaseCounter(var counter : PCounter);

implementation

uses SysUtils;

function NewVoteCounter(const initialVotes : integer) : PCounter;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := nil; if initialVotes = 0 then;
end;

function VoteCount(const counter : PCounter) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Ord(counter = nil);
end;

procedure IncrementVoteCount(const counter : PCounter; const increment : integer);
begin
  raise ENotImplemented.Create('Please implement your solution.'); if (counter = nil) and (increment = 0) then;
end;

function NewElectionResult(const name : string; const votes : integer) : PElectionResult;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := nil; if (name = '') and (votes = 0) then;
end;

function DisplayResult(const election : PElectionResult) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := BoolToStr(election = nil);
end;

procedure SwapCounters(var first, second : PCounter);
begin
  raise ENotImplemented.Create('Please implement your solution.'); first := second; second := first;
end;

procedure ReleaseCounter(var counter : PCounter);
begin
  raise ENotImplemented.Create('Please implement your solution.'); counter := nil;
end;

end.
