# Instructions

In this exercise, you will be processing log lines.

Each log line is a string formatted as `'[<LVL>]: <MESSAGE>'`, where `<LVL>` is always three characters.

These are the different log levels:

| Level   | Code in the log |
| ------- | --------------- |
| trace   | `TRC`           |
| debug   | `DBG`           |
| info    | `INF`           |
| warning | `WRN`           |
| error   | `ERR`           |
| fatal   | `FTL`           |

The file `LogsLogsLogs.pas` already declares an enumeration, `TLogLevel`, with a value for each level, and one more, `llUnknown`, for a log line whose level is none of these:

```pascal
type
  TLogLevel = (llUnknown, llTrace, llDebug, llInfo, llWarning, llError, llFatal);
```

You have four tasks.

## 1. Parse the log level

Complete the `ParseLogLevel` function, which takes a log line, a `string`.
It returns the line's level, a `TLogLevel`.

If the line's level is none of the six codes in the table, it returns `llUnknown`.
The codes are case-sensitive, so `inf` is unknown too.

```pascal
ParseLogLevel('[INF]: File deleted')                             // => llInfo
ParseLogLevel('[XYZ]: Overly specific, out of context message') // => llUnknown
```

## 2. Convert a log line to the short format

To save disk space, the log lines are to be stored in a shorter format, `'<ENCODED_LEVEL>:<MESSAGE>'`, where the encoded level is a number:

| Level       | Number |
| ----------- | ------ |
| `llUnknown` | 0      |
| `llTrace`   | 1      |
| `llDebug`   | 2      |
| `llInfo`    | 4      |
| `llWarning` | 5      |
| `llError`   | 6      |
| `llFatal`   | 42     |

Complete the `OutputForShortLog` function, which takes a log level, a `TLogLevel`, and a message, a `string`.
It returns the short log line, a `string`.

```pascal
OutputForShortLog(llError, 'Stack overflow') // => '6:Stack overflow'
```

## 3. Spot the problems

The levels from warning to fatal mean that something has gone wrong.

Complete the `IsProblem` function, which takes a log level, a `TLogLevel`, and returns a `boolean`.
It returns `true` for `llWarning`, `llError` and `llFatal`, and `false` for the other levels, including `llUnknown`.

```pascal
IsProblem(llError) // => true
IsProblem(llInfo)  // => false
```

## 4. Escalate a log level

When a problem keeps happening, its log lines are to be given the next, more serious level.

Complete the `EscalateLevel` function, which takes a log level, a `TLogLevel`, and returns the next level up, a `TLogLevel`.
`llFatal` is already the most serious level, so it stays `llFatal`, and `llUnknown` stays `llUnknown`.

```pascal
EscalateLevel(llInfo)  // => llWarning
EscalateLevel(llFatal) // => llFatal
```
