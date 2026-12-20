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
  New(result);
  result^ := initialVotes;
end;

function VoteCount(const counter : PCounter) : integer;
begin
  if counter = nil then
    result := 0
  else
    result := counter^;
end;

procedure IncrementVoteCount(const counter : PCounter; const increment : integer);
begin
  counter^ := counter^ + increment;
end;

function NewElectionResult(const name : string; const votes : integer) : PElectionResult;
begin
  New(result);
  result^.name := name;
  result^.votes := votes;
end;

function DisplayResult(const election : PElectionResult) : string;
begin
  result := election^.name + ' (' + IntToStr(election^.votes) + ')';
end;

procedure SwapCounters(var first, second : PCounter);
var
  temp : PCounter;
begin
  temp := first;
  first := second;
  second := temp;
end;

procedure ReleaseCounter(var counter : PCounter);
begin
  Dispose(counter);
  counter := nil;
end;

end.
