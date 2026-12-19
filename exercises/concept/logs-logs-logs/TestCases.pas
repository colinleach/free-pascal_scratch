unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  LogsLogsLogsTest = class(TTestCase)
  published
    // Task 1: Parse the log level
    procedure parse_a_trace_level;
    procedure parse_a_debug_level;
    procedure parse_an_info_level;
    procedure parse_a_warning_level;
    procedure parse_an_error_level;
    procedure parse_a_fatal_level;
    procedure parse_an_unknown_level;
    procedure parse_a_lowercase_level_as_unknown;
    procedure parse_a_near_miss_as_unknown;
    procedure parse_an_empty_line_as_unknown;
    // Task 2: Convert a log line to the short format
    procedure short_log_for_an_unknown_level;
    procedure short_log_for_a_trace_level;
    procedure short_log_for_a_debug_level;
    procedure short_log_for_an_info_level;
    procedure short_log_for_a_warning_level;
    procedure short_log_for_an_error_level;
    procedure short_log_for_a_fatal_level;
    // Task 3: Spot the problems
    procedure unknown_is_not_a_problem;
    procedure trace_is_not_a_problem;
    procedure info_is_not_a_problem;
    procedure warning_is_a_problem;
    procedure error_is_a_problem;
    procedure fatal_is_a_problem;
    // Task 4: Escalate a log level
    procedure escalate_trace_to_debug;
    procedure escalate_info_to_warning;
    procedure escalate_error_to_fatal;
    procedure fatal_stays_fatal;
    procedure unknown_stays_unknown;
  end;

implementation

uses LogsLogsLogs;

// TapAssertTrue cannot compare a TLogLevel, so the tests compare names, such as 'llInfo'.
function LevelName(const level : TLogLevel) : string;
begin
  WriteStr(result, level);
end;

// Task 1: Parse the log level

procedure LogsLogsLogsTest.parse_a_trace_level;
begin
  TapAssertTrue(Self, 'parse a trace level', 'llTrace', LevelName(LogsLogsLogs.ParseLogLevel('[TRC]: Line 84 - Console.WriteLine(''Hello World'');')));
end;

procedure LogsLogsLogsTest.parse_a_debug_level;
begin
  TapAssertTrue(Self, 'parse a debug level', 'llDebug', LevelName(LogsLogsLogs.ParseLogLevel('[DBG]: ; expected')));
end;

procedure LogsLogsLogsTest.parse_an_info_level;
begin
  TapAssertTrue(Self, 'parse an info level', 'llInfo', LevelName(LogsLogsLogs.ParseLogLevel('[INF]: File deleted')));
end;

procedure LogsLogsLogsTest.parse_a_warning_level;
begin
  TapAssertTrue(Self, 'parse a warning level', 'llWarning', LevelName(LogsLogsLogs.ParseLogLevel('[WRN]: Timezone not set')));
end;

procedure LogsLogsLogsTest.parse_an_error_level;
begin
  TapAssertTrue(Self, 'parse an error level', 'llError', LevelName(LogsLogsLogs.ParseLogLevel('[ERR]: Disk full')));
end;

procedure LogsLogsLogsTest.parse_a_fatal_level;
begin
  TapAssertTrue(Self, 'parse a fatal level', 'llFatal', LevelName(LogsLogsLogs.ParseLogLevel('[FTL]: Not enough memory')));
end;

procedure LogsLogsLogsTest.parse_an_unknown_level;
begin
  TapAssertTrue(Self, 'parse an unknown level', 'llUnknown', LevelName(LogsLogsLogs.ParseLogLevel('[XYZ]: Overly specific, out of context message')));
end;

procedure LogsLogsLogsTest.parse_a_lowercase_level_as_unknown;
begin
  TapAssertTrue(Self, 'parse a lowercase level as unknown', 'llUnknown', LevelName(LogsLogsLogs.ParseLogLevel('[inf]: File deleted')));
end;

procedure LogsLogsLogsTest.parse_a_near_miss_as_unknown;
begin
  TapAssertTrue(Self, 'parse a near miss as unknown', 'llUnknown', LevelName(LogsLogsLogs.ParseLogLevel('[WRX]: Timezone not set')));
end;

procedure LogsLogsLogsTest.parse_an_empty_line_as_unknown;
begin
  TapAssertTrue(Self, 'parse an empty line as unknown', 'llUnknown', LevelName(LogsLogsLogs.ParseLogLevel('')));
end;

// Task 2: Convert a log line to the short format

procedure LogsLogsLogsTest.short_log_for_an_unknown_level;
begin
  TapAssertTrue(Self, 'short log for an unknown level', '0:Something odd', LogsLogsLogs.OutputForShortLog(llUnknown, 'Something odd'));
end;

procedure LogsLogsLogsTest.short_log_for_a_trace_level;
begin
  TapAssertTrue(Self, 'short log for a trace level', '1:Line 84', LogsLogsLogs.OutputForShortLog(llTrace, 'Line 84'));
end;

procedure LogsLogsLogsTest.short_log_for_a_debug_level;
begin
  TapAssertTrue(Self, 'short log for a debug level', '2:; expected', LogsLogsLogs.OutputForShortLog(llDebug, '; expected'));
end;

procedure LogsLogsLogsTest.short_log_for_an_info_level;
begin
  TapAssertTrue(Self, 'short log for an info level', '4:File deleted', LogsLogsLogs.OutputForShortLog(llInfo, 'File deleted'));
end;

procedure LogsLogsLogsTest.short_log_for_a_warning_level;
begin
  TapAssertTrue(Self, 'short log for a warning level', '5:Timezone not set', LogsLogsLogs.OutputForShortLog(llWarning, 'Timezone not set'));
end;

procedure LogsLogsLogsTest.short_log_for_an_error_level;
begin
  TapAssertTrue(Self, 'short log for an error level', '6:Stack overflow', LogsLogsLogs.OutputForShortLog(llError, 'Stack overflow'));
end;

procedure LogsLogsLogsTest.short_log_for_a_fatal_level;
begin
  TapAssertTrue(Self, 'short log for a fatal level', '42:Dumping all memory', LogsLogsLogs.OutputForShortLog(llFatal, 'Dumping all memory'));
end;

// Task 3: Spot the problems

procedure LogsLogsLogsTest.unknown_is_not_a_problem;
begin
  TapAssertTrue(Self, 'unknown is not a problem', false, LogsLogsLogs.IsProblem(llUnknown));
end;

procedure LogsLogsLogsTest.trace_is_not_a_problem;
begin
  TapAssertTrue(Self, 'trace is not a problem', false, LogsLogsLogs.IsProblem(llTrace));
end;

procedure LogsLogsLogsTest.info_is_not_a_problem;
begin
  TapAssertTrue(Self, 'info is not a problem', false, LogsLogsLogs.IsProblem(llInfo));
end;

procedure LogsLogsLogsTest.warning_is_a_problem;
begin
  TapAssertTrue(Self, 'warning is a problem', true, LogsLogsLogs.IsProblem(llWarning));
end;

procedure LogsLogsLogsTest.error_is_a_problem;
begin
  TapAssertTrue(Self, 'error is a problem', true, LogsLogsLogs.IsProblem(llError));
end;

procedure LogsLogsLogsTest.fatal_is_a_problem;
begin
  TapAssertTrue(Self, 'fatal is a problem', true, LogsLogsLogs.IsProblem(llFatal));
end;

// Task 4: Escalate a log level

procedure LogsLogsLogsTest.escalate_trace_to_debug;
begin
  TapAssertTrue(Self, 'escalate trace to debug', 'llDebug', LevelName(LogsLogsLogs.EscalateLevel(llTrace)));
end;

procedure LogsLogsLogsTest.escalate_info_to_warning;
begin
  TapAssertTrue(Self, 'escalate info to warning', 'llWarning', LevelName(LogsLogsLogs.EscalateLevel(llInfo)));
end;

procedure LogsLogsLogsTest.escalate_error_to_fatal;
begin
  TapAssertTrue(Self, 'escalate error to fatal', 'llFatal', LevelName(LogsLogsLogs.EscalateLevel(llError)));
end;

procedure LogsLogsLogsTest.fatal_stays_fatal;
begin
  TapAssertTrue(Self, 'fatal stays fatal', 'llFatal', LevelName(LogsLogsLogs.EscalateLevel(llFatal)));
end;

procedure LogsLogsLogsTest.unknown_stays_unknown;
begin
  TapAssertTrue(Self, 'unknown stays unknown', 'llUnknown', LevelName(LogsLogsLogs.EscalateLevel(llUnknown)));
end;

initialization
RegisterTest(LogsLogsLogsTest);

end.
