unit LogsLogsLogs;

{$mode ObjFPC}{$H+}

interface

type
  TLogLevel = (llUnknown, llTrace, llDebug, llInfo, llWarning, llError, llFatal);

function ParseLogLevel(const logLine : string) : TLogLevel;
function OutputForShortLog(const level : TLogLevel; const message : string) : string;
function IsProblem(const level : TLogLevel) : boolean;
function EscalateLevel(const level : TLogLevel) : TLogLevel;

implementation

uses SysUtils;

function ParseLogLevel(const logLine : string) : TLogLevel;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := TLogLevel(Length(logLine));
end;

function OutputForShortLog(const level : TLogLevel; const message : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := IntToStr(Ord(level)) + message;
end;

function IsProblem(const level : TLogLevel) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Ord(level) = 0;
end;

function EscalateLevel(const level : TLogLevel) : TLogLevel;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := level;
end;

end.
