unit LogLevels;

{$mode ObjFPC}{$H+}

interface

function LogLevel(const line : string) : string;
function Message(const line : string) : string;
function Reformat(const line : string) : string;
function ShortFormat(const line : string) : string;
function LongFormat(const shortLine : string) : string;

implementation

uses SysUtils;

function LogLevel(const line : string) : string;
begin
  result := Copy(line, 2, Pos(']', line) - 2);
end;

function Message(const line : string) : string;
begin
  // Skip the level, then "]", ":" and " "
  result := Copy(line, Pos(']', line) + 3);
end;

function Reformat(const line : string) : string;
begin
  result := Message(line) + ' (' + LowerCase(LogLevel(line)) + ')';
end;

function CodeForLevel(const level : string) : integer;
begin
  if level = 'INFO' then
    result := 1
  else if level = 'WARNING' then
    result := 2
  else
    result := 3;
end;

function ShortFormat(const line : string) : string;
begin
  result := IntToStr(CodeForLevel(LogLevel(line))) + ':' + Message(line);
end;

function LevelForCode(const code : integer) : string;
begin
  if code = 1 then
    result := 'INFO'
  else if code = 2 then
    result := 'WARNING'
  else
    result := 'ERROR';
end;

function LongFormat(const shortLine : string) : string;
begin
  result := '[' + LevelForCode(StrToInt(Copy(shortLine, 1, 1))) + ']: ' + Copy(shortLine, 3);
end;

end.
