unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  LogLevelsTest = class(TTestCase)
  published
    // Task 1: Get the log level from a log line
    procedure log_level_info;
    procedure log_level_warning;
    procedure log_level_error;
    procedure log_level_short_message;
    procedure log_level_message_naming_another_level;
    // Task 2: Get the message from a log line
    procedure message_info;
    procedure message_warning;
    procedure message_error;
    procedure message_with_a_colon;
    procedure message_with_quotes;
    procedure message_with_spaces_at_the_end;
    // Task 3: Reformat a log line
    procedure reformat_info;
    procedure reformat_warning;
    procedure reformat_error;
    procedure reformat_short_message;
    // Task 4: Convert to the short format
    procedure short_format_info;
    procedure short_format_warning;
    procedure short_format_error;
    procedure short_format_message_with_a_colon;
    // Task 5: Convert back to the long format
    procedure long_format_info;
    procedure long_format_warning;
    procedure long_format_error;
    procedure long_format_message_with_a_colon;
    procedure long_format_message_starting_with_a_digit;
  end;

implementation

uses LogLevels;

// Task 1: Get the log level from a log line

procedure LogLevelsTest.log_level_info;
begin
  TapAssertTrue(Self, 'log level info', 'INFO', LogLevels.LogLevel('[INFO]: Operation completed'));
end;

procedure LogLevelsTest.log_level_warning;
begin
  TapAssertTrue(Self, 'log level warning', 'WARNING', LogLevels.LogLevel('[WARNING]: Disk almost full'));
end;

procedure LogLevelsTest.log_level_error;
begin
  TapAssertTrue(Self, 'log level error', 'ERROR', LogLevels.LogLevel('[ERROR]: Invalid operation'));
end;

procedure LogLevelsTest.log_level_short_message;
begin
  TapAssertTrue(Self, 'log level short message', 'INFO', LogLevels.LogLevel('[INFO]: OK'));
end;

procedure LogLevelsTest.log_level_message_naming_another_level;
begin
  TapAssertTrue(Self, 'log level message naming another level', 'ERROR', LogLevels.LogLevel('[ERROR]: [INFO] was expected'));
end;

// Task 2: Get the message from a log line

procedure LogLevelsTest.message_info;
begin
  TapAssertTrue(Self, 'message info', 'Operation completed', LogLevels.Message('[INFO]: Operation completed'));
end;

procedure LogLevelsTest.message_warning;
begin
  TapAssertTrue(Self, 'message warning', 'Disk almost full', LogLevels.Message('[WARNING]: Disk almost full'));
end;

procedure LogLevelsTest.message_error;
begin
  TapAssertTrue(Self, 'message error', 'Invalid operation', LogLevels.Message('[ERROR]: Invalid operation'));
end;

procedure LogLevelsTest.message_with_a_colon;
begin
  TapAssertTrue(Self, 'message with a colon', 'Stack overflow: too deep', LogLevels.Message('[ERROR]: Stack overflow: too deep'));
end;

procedure LogLevelsTest.message_with_quotes;
begin
  TapAssertTrue(Self, 'message with quotes', 'User said ''hi''', LogLevels.Message('[INFO]: User said ''hi'''));
end;

procedure LogLevelsTest.message_with_spaces_at_the_end;
begin
  TapAssertTrue(Self, 'message with spaces at the end', 'Low disk  ', LogLevels.Message('[WARNING]: Low disk  '));
end;

// Task 3: Reformat a log line

procedure LogLevelsTest.reformat_info;
begin
  TapAssertTrue(Self, 'reformat info', 'Operation completed (info)', LogLevels.Reformat('[INFO]: Operation completed'));
end;

procedure LogLevelsTest.reformat_warning;
begin
  TapAssertTrue(Self, 'reformat warning', 'Disk almost full (warning)', LogLevels.Reformat('[WARNING]: Disk almost full'));
end;

procedure LogLevelsTest.reformat_error;
begin
  TapAssertTrue(Self, 'reformat error', 'Invalid operation (error)', LogLevels.Reformat('[ERROR]: Invalid operation'));
end;

procedure LogLevelsTest.reformat_short_message;
begin
  TapAssertTrue(Self, 'reformat short message', 'OK (info)', LogLevels.Reformat('[INFO]: OK'));
end;

// Task 4: Convert to the short format

procedure LogLevelsTest.short_format_info;
begin
  TapAssertTrue(Self, 'short format info', '1:Operation completed', LogLevels.ShortFormat('[INFO]: Operation completed'));
end;

procedure LogLevelsTest.short_format_warning;
begin
  TapAssertTrue(Self, 'short format warning', '2:Disk almost full', LogLevels.ShortFormat('[WARNING]: Disk almost full'));
end;

procedure LogLevelsTest.short_format_error;
begin
  TapAssertTrue(Self, 'short format error', '3:Invalid operation', LogLevels.ShortFormat('[ERROR]: Invalid operation'));
end;

procedure LogLevelsTest.short_format_message_with_a_colon;
begin
  TapAssertTrue(Self, 'short format message with a colon', '3:Stack overflow: too deep', LogLevels.ShortFormat('[ERROR]: Stack overflow: too deep'));
end;

// Task 5: Convert back to the long format

procedure LogLevelsTest.long_format_info;
begin
  TapAssertTrue(Self, 'long format info', '[INFO]: Operation completed', LogLevels.LongFormat('1:Operation completed'));
end;

procedure LogLevelsTest.long_format_warning;
begin
  TapAssertTrue(Self, 'long format warning', '[WARNING]: Disk almost full', LogLevels.LongFormat('2:Disk almost full'));
end;

procedure LogLevelsTest.long_format_error;
begin
  TapAssertTrue(Self, 'long format error', '[ERROR]: Invalid operation', LogLevels.LongFormat('3:Invalid operation'));
end;

procedure LogLevelsTest.long_format_message_with_a_colon;
begin
  TapAssertTrue(Self, 'long format message with a colon', '[WARNING]: Low memory: 5% free', LogLevels.LongFormat('2:Low memory: 5% free'));
end;

procedure LogLevelsTest.long_format_message_starting_with_a_digit;
begin
  TapAssertTrue(Self, 'long format message starting with a digit', '[INFO]: 2 files saved', LogLevels.LongFormat('1:2 files saved'));
end;

initialization
RegisterTest(LogLevelsTest);

end.
