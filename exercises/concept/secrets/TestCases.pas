unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  SecretsTest = class(TTestCase)
  published
    // Task 1: Shift back the bits
    procedure shift_back_2_places;
    procedure shift_back_4_places;
    procedure shift_back_0_places;
    procedure shift_the_only_bit_out;
    procedure shift_back_a_negative_value;
    procedure shift_back_the_sign_bit;
    // Task 2: Set some bits
    procedure set_bits;
    procedure set_bits_that_are_already_set;
    procedure set_no_bits;
    procedure set_bits_of_zero;
    procedure set_all_bits;
    // Task 3: Flip specific bits
    procedure flip_bits;
    procedure flip_every_set_bit;
    procedure flip_no_bits;
    procedure flip_all_bits;
    // Task 4: Clear specific bits
    procedure clear_bits;
    procedure clear_every_set_bit;
    procedure clear_no_bits;
    procedure clear_bits_that_are_not_set;
    procedure clear_the_lowest_bits_of_a_negative_value;
    // Task 5: Check a single bit
    procedure bit_1_is_set;
    procedure bit_0_is_not_set;
    procedure bit_2_is_set;
    procedure bit_3_is_not_set;
    procedure the_sign_bit_is_set;
    procedure the_sign_bit_is_not_set;
  end;

implementation

uses Secrets;

// Task 1: Shift back the bits

procedure SecretsTest.shift_back_2_places;
begin
  TapAssertTrue(Self, 'shift back 2 places', %0010, Secrets.ShiftBack(%1001, 2));
end;

procedure SecretsTest.shift_back_4_places;
begin
  TapAssertTrue(Self, 'shift back 4 places', %1111, Secrets.ShiftBack(%11110000, 4));
end;

procedure SecretsTest.shift_back_0_places;
begin
  TapAssertTrue(Self, 'shift back 0 places', %1101, Secrets.ShiftBack(%1101, 0));
end;

procedure SecretsTest.shift_the_only_bit_out;
begin
  TapAssertTrue(Self, 'shift the only bit out', 0, Secrets.ShiftBack(%1, 1));
end;

procedure SecretsTest.shift_back_a_negative_value;
begin
  TapAssertTrue(Self, 'shift back a negative value', 15, Secrets.ShiftBack(-1, 28));
end;

procedure SecretsTest.shift_back_the_sign_bit;
begin
  TapAssertTrue(Self, 'shift back the sign bit', 1, Secrets.ShiftBack(-2147483648, 31));
end;

// Task 2: Set some bits

procedure SecretsTest.set_bits;
begin
  TapAssertTrue(Self, 'set bits', %0111, Secrets.SetBits(%0110, %0101));
end;

procedure SecretsTest.set_bits_that_are_already_set;
begin
  TapAssertTrue(Self, 'set bits that are already set', %1111, Secrets.SetBits(%1111, %0101));
end;

procedure SecretsTest.set_no_bits;
begin
  TapAssertTrue(Self, 'set no bits', %1000, Secrets.SetBits(%1000, 0));
end;

procedure SecretsTest.set_bits_of_zero;
begin
  TapAssertTrue(Self, 'set bits of zero', %1111, Secrets.SetBits(0, %1111));
end;

procedure SecretsTest.set_all_bits;
begin
  TapAssertTrue(Self, 'set all bits', -1, Secrets.SetBits(%0110, -1));
end;

// Task 3: Flip specific bits

procedure SecretsTest.flip_bits;
begin
  TapAssertTrue(Self, 'flip bits', %1001, Secrets.FlipBits(%1100, %0101));
end;

procedure SecretsTest.flip_every_set_bit;
begin
  TapAssertTrue(Self, 'flip every set bit', 0, Secrets.FlipBits(%1111, %1111));
end;

procedure SecretsTest.flip_no_bits;
begin
  TapAssertTrue(Self, 'flip no bits', %1010, Secrets.FlipBits(%1010, 0));
end;

procedure SecretsTest.flip_all_bits;
begin
  TapAssertTrue(Self, 'flip all bits', -7, Secrets.FlipBits(%0110, -1));
end;

// Task 4: Clear specific bits

procedure SecretsTest.clear_bits;
begin
  TapAssertTrue(Self, 'clear bits', %0010, Secrets.ClearBits(%0110, %0101));
end;

procedure SecretsTest.clear_every_set_bit;
begin
  TapAssertTrue(Self, 'clear every set bit', 0, Secrets.ClearBits(%1111, %1111));
end;

procedure SecretsTest.clear_no_bits;
begin
  TapAssertTrue(Self, 'clear no bits', %1010, Secrets.ClearBits(%1010, 0));
end;

procedure SecretsTest.clear_bits_that_are_not_set;
begin
  TapAssertTrue(Self, 'clear bits that are not set', %1010, Secrets.ClearBits(%1010, %0101));
end;

procedure SecretsTest.clear_the_lowest_bits_of_a_negative_value;
begin
  TapAssertTrue(Self, 'clear the lowest bits of a negative value', -16, Secrets.ClearBits(-1, %1111));
end;

// Task 5: Check a single bit

procedure SecretsTest.bit_1_is_set;
begin
  TapAssertTrue(Self, 'bit 1 is set', true, Secrets.IsBitSet(%0110, 1));
end;

procedure SecretsTest.bit_0_is_not_set;
begin
  TapAssertTrue(Self, 'bit 0 is not set', false, Secrets.IsBitSet(%0110, 0));
end;

procedure SecretsTest.bit_2_is_set;
begin
  TapAssertTrue(Self, 'bit 2 is set', true, Secrets.IsBitSet(%0110, 2));
end;

procedure SecretsTest.bit_3_is_not_set;
begin
  TapAssertTrue(Self, 'bit 3 is not set', false, Secrets.IsBitSet(%0110, 3));
end;

procedure SecretsTest.the_sign_bit_is_set;
begin
  TapAssertTrue(Self, 'the sign bit is set', true, Secrets.IsBitSet(-2147483648, 31));
end;

procedure SecretsTest.the_sign_bit_is_not_set;
begin
  TapAssertTrue(Self, 'the sign bit is not set', false, Secrets.IsBitSet(2147483647, 31));
end;

initialization
RegisterTest(SecretsTest);

end.
