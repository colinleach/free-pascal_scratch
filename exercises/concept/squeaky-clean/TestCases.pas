unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  SqueakyCleanTest = class(TTestCase)
  published
    // Task 1: Replace hyphens with underscores
    procedure transform_hyphen;
    procedure transform_lowercase_letter;
    procedure transform_underscore;
    procedure transform_exclamation_mark;
    // Task 2: Remove white space
    procedure transform_space;
    procedure transform_tab;
    // Task 3: Convert camelCase to kebab-case
    procedure transform_capital_D;
    procedure transform_capital_A;
    procedure transform_capital_Z;
    procedure transform_lowercase_d;
    procedure transform_at_sign_before_A;
    procedure transform_bracket_after_Z;
    // Task 4: Omit digits
    procedure transform_digit_7;
    procedure transform_digit_0;
    procedure transform_digit_9;
    procedure transform_slash_before_0;
    procedure transform_colon_after_9;
    // Task 5: Clean an identifier
    procedure clean_mixed_identifier;
    procedure clean_empty_identifier;
    procedure clean_identifier_with_hyphen;
    procedure clean_identifier_with_spaces;
    procedure clean_identifier_with_spaces_at_the_ends;
    procedure clean_identifier_with_tab;
    procedure clean_camelCase_identifier;
    procedure clean_digits_spaces_and_capitals;
    // Task 6: Check whether an identifier is clean
    procedure is_clean_with_underscore;
    procedure is_clean_with_hyphen;
    procedure is_clean_with_letters_only;
    procedure is_clean_when_empty;
    procedure is_not_clean_with_capital;
    procedure is_not_clean_with_space;
    procedure is_not_clean_with_space_at_the_end;
    procedure is_not_clean_with_digit;
    procedure is_not_clean_with_question_mark;
    procedure is_not_clean_with_backquote_before_a;
    procedure is_not_clean_with_brace_after_z;
  end;

implementation

uses SqueakyClean;

// Task 1: Replace hyphens with underscores

procedure SqueakyCleanTest.transform_hyphen;
begin
  TapAssertTrue(Self, 'transform hyphen', '_', SqueakyClean.Transform('-'));
end;

procedure SqueakyCleanTest.transform_lowercase_letter;
begin
  TapAssertTrue(Self, 'transform lowercase letter', 'a', SqueakyClean.Transform('a'));
end;

procedure SqueakyCleanTest.transform_underscore;
begin
  TapAssertTrue(Self, 'transform underscore', '_', SqueakyClean.Transform('_'));
end;

procedure SqueakyCleanTest.transform_exclamation_mark;
begin
  TapAssertTrue(Self, 'transform exclamation mark', '!', SqueakyClean.Transform('!'));
end;

// Task 2: Remove white space

procedure SqueakyCleanTest.transform_space;
begin
  TapAssertTrue(Self, 'transform space', '', SqueakyClean.Transform(' '));
end;

procedure SqueakyCleanTest.transform_tab;
begin
  TapAssertTrue(Self, 'transform tab', '', SqueakyClean.Transform(#9));
end;

// Task 3: Convert camelCase to kebab-case

procedure SqueakyCleanTest.transform_capital_D;
begin
  TapAssertTrue(Self, 'transform capital D', '-d', SqueakyClean.Transform('D'));
end;

procedure SqueakyCleanTest.transform_capital_A;
begin
  TapAssertTrue(Self, 'transform capital A', '-a', SqueakyClean.Transform('A'));
end;

procedure SqueakyCleanTest.transform_capital_Z;
begin
  TapAssertTrue(Self, 'transform capital Z', '-z', SqueakyClean.Transform('Z'));
end;

procedure SqueakyCleanTest.transform_lowercase_d;
begin
  TapAssertTrue(Self, 'transform lowercase d', 'd', SqueakyClean.Transform('d'));
end;

procedure SqueakyCleanTest.transform_at_sign_before_A;
begin
  TapAssertTrue(Self, 'transform at sign before A', '@', SqueakyClean.Transform('@'));
end;

procedure SqueakyCleanTest.transform_bracket_after_Z;
begin
  TapAssertTrue(Self, 'transform bracket after Z', '[', SqueakyClean.Transform('['));
end;

// Task 4: Omit digits

procedure SqueakyCleanTest.transform_digit_7;
begin
  TapAssertTrue(Self, 'transform digit 7', '', SqueakyClean.Transform('7'));
end;

procedure SqueakyCleanTest.transform_digit_0;
begin
  TapAssertTrue(Self, 'transform digit 0', '', SqueakyClean.Transform('0'));
end;

procedure SqueakyCleanTest.transform_digit_9;
begin
  TapAssertTrue(Self, 'transform digit 9', '', SqueakyClean.Transform('9'));
end;

procedure SqueakyCleanTest.transform_slash_before_0;
begin
  TapAssertTrue(Self, 'transform slash before 0', '/', SqueakyClean.Transform('/'));
end;

procedure SqueakyCleanTest.transform_colon_after_9;
begin
  TapAssertTrue(Self, 'transform colon after 9', ':', SqueakyClean.Transform(':'));
end;

// Task 5: Clean an identifier

procedure SqueakyCleanTest.clean_mixed_identifier;
begin
  TapAssertTrue(Self, 'clean mixed identifier', 'ab-cd_x!', SqueakyClean.Clean('  a2b Cd-x!  '));
end;

procedure SqueakyCleanTest.clean_empty_identifier;
begin
  TapAssertTrue(Self, 'clean empty identifier', '', SqueakyClean.Clean(''));
end;

procedure SqueakyCleanTest.clean_identifier_with_hyphen;
begin
  TapAssertTrue(Self, 'clean identifier with hyphen', 'my_id', SqueakyClean.Clean('my-id'));
end;

procedure SqueakyCleanTest.clean_identifier_with_spaces;
begin
  TapAssertTrue(Self, 'clean identifier with spaces', 'myid', SqueakyClean.Clean('my   id'));
end;

procedure SqueakyCleanTest.clean_identifier_with_spaces_at_the_ends;
begin
  TapAssertTrue(Self, 'clean identifier with spaces at the ends', 'myid', SqueakyClean.Clean('   my   id  '));
end;

procedure SqueakyCleanTest.clean_identifier_with_tab;
begin
  TapAssertTrue(Self, 'clean identifier with tab', 'myid', SqueakyClean.Clean('my' + #9 + 'id'));
end;

procedure SqueakyCleanTest.clean_camelCase_identifier;
begin
  TapAssertTrue(Self, 'clean camelCase identifier', 'my-i-d', SqueakyClean.Clean('myID'));
end;

procedure SqueakyCleanTest.clean_digits_spaces_and_capitals;
begin
  TapAssertTrue(Self, 'clean digits spaces and capitals', 'c-abc-d', SqueakyClean.Clean('9 cAbcD'));
end;

// Task 6: Check whether an identifier is clean

procedure SqueakyCleanTest.is_clean_with_underscore;
begin
  TapAssertTrue(Self, 'is clean with underscore', true, SqueakyClean.IsClean('my_id'));
end;

procedure SqueakyCleanTest.is_clean_with_hyphen;
begin
  TapAssertTrue(Self, 'is clean with hyphen', true, SqueakyClean.IsClean('my-id'));
end;

procedure SqueakyCleanTest.is_clean_with_letters_only;
begin
  TapAssertTrue(Self, 'is clean with letters only', true, SqueakyClean.IsClean('abc'));
end;

procedure SqueakyCleanTest.is_clean_when_empty;
begin
  TapAssertTrue(Self, 'is clean when empty', true, SqueakyClean.IsClean(''));
end;

procedure SqueakyCleanTest.is_not_clean_with_capital;
begin
  TapAssertTrue(Self, 'is not clean with capital', false, SqueakyClean.IsClean('myId'));
end;

procedure SqueakyCleanTest.is_not_clean_with_space;
begin
  TapAssertTrue(Self, 'is not clean with space', false, SqueakyClean.IsClean('my id'));
end;

procedure SqueakyCleanTest.is_not_clean_with_space_at_the_end;
begin
  TapAssertTrue(Self, 'is not clean with space at the end', false, SqueakyClean.IsClean('my_id '));
end;

procedure SqueakyCleanTest.is_not_clean_with_digit;
begin
  TapAssertTrue(Self, 'is not clean with digit', false, SqueakyClean.IsClean('id9'));
end;

procedure SqueakyCleanTest.is_not_clean_with_question_mark;
begin
  TapAssertTrue(Self, 'is not clean with question mark', false, SqueakyClean.IsClean('what?'));
end;

procedure SqueakyCleanTest.is_not_clean_with_backquote_before_a;
begin
  TapAssertTrue(Self, 'is not clean with backquote before a', false, SqueakyClean.IsClean('`id'));
end;

procedure SqueakyCleanTest.is_not_clean_with_brace_after_z;
begin
  TapAssertTrue(Self, 'is not clean with brace after z', false, SqueakyClean.IsClean('id{'));
end;

initialization
RegisterTest(SqueakyCleanTest);

end.
