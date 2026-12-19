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
  case Copy(logLine, 2, 3) of
    'TRC': result := llTrace;
    'DBG': result := llDebug;
    'INF': result := llInfo;
    'WRN': result := llWarning;
    'ERR': result := llError;
    'FTL': result := llFatal;
  else
    result := llUnknown;
  end;
end;

function OutputForShortLog(const level : TLogLevel; const message : string) : string;
var
  code : integer;
begin
  case level of
    llTrace: code := 1;
    llDebug: code := 2;
    llInfo: code := 4;
    llWarning: code := 5;
    llError: code := 6;
    llFatal: code := 42;
  else
    code := 0;
  end;
  result := IntToStr(code) + ':' + message;
end;

function IsProblem(const level : TLogLevel) : boolean;
begin
  result := level >= llWarning;
end;

function EscalateLevel(const level : TLogLevel) : TLogLevel;
begin
  if (level = llUnknown) or (level = High(TLogLevel)) then
    result := level
  else
    result := Succ(level);
end;

end.
