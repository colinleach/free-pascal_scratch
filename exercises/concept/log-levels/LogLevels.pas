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
  raise ENotImplemented.Create('Please implement your solution.'); result := line;
end;

function Message(const line : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := line;
end;

function Reformat(const line : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := line;
end;

function ShortFormat(const line : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := line;
end;

function LongFormat(const shortLine : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := shortLine;
end;

end.
