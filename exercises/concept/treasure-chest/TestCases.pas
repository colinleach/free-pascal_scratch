unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  TreasureChestTest = class(TTestCase)
  published
    // Task 1: Open the chest
    procedure right_password_opens_the_chest;
    procedure right_password_gives_the_gold;
    procedure right_password_gives_the_map;
    procedure right_password_gives_the_gem;
    procedure wrong_password_does_not_open_the_chest;
    procedure wrong_password_gives_no_gold;
    procedure wrong_password_gives_an_empty_string;
    procedure wrong_password_gives_an_empty_gem;
    procedure passwords_are_case_sensitive;
    procedure each_chest_keeps_its_own_treasure;
    // Task 2: Swap the treasure
    procedure swap_with_the_right_password;
    procedure swap_gives_back_the_old_treasure;
    procedure swap_locks_the_new_treasure_in_the_chest;
    procedure swap_a_map;
    procedure swap_a_gem;
    procedure swap_with_the_wrong_password;
    procedure wrong_password_leaves_the_coins;
    procedure wrong_password_leaves_the_chest;
    // Task 3: Copy the treasure
    procedure three_copies_of_the_gold;
    procedure copies_hold_the_gold;
    procedure copies_of_the_map;
    procedure copies_of_the_gem;
    procedure no_copies;
    procedure wrong_password_gives_no_copies;
  end;

implementation

uses TreasureChest;

// Specializing a class that uses Generics.Collections needs this line too.
// It comes after the uses clauses, since loading those units resets it here.
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}

type
  TGem = record
    Name : string;
    Carats : integer;
  end;

  TGoldChest = specialize TTreasureChest<integer>;
  TMapChest = specialize TTreasureChest<string>;
  TGemChest = specialize TTreasureChest<TGem>;

function MakeGem(const name : string; const carats : integer) : TGem;
begin
  result.Name := name;
  result.Carats := carats;
end;

// Task 1: Open the chest

procedure TreasureChestTest.right_password_opens_the_chest;
var
  gold : TGoldChest;
  amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    TapAssertTrue(Self, 'right password opens the chest', true, gold.GetTreasure('open sesame', amount));
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.right_password_gives_the_gold;
var
  gold : TGoldChest;
  amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    gold.GetTreasure('open sesame', amount);
    TapAssertTrue(Self, 'right password gives the gold', 1000, amount);
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.right_password_gives_the_map;
var
  map : TMapChest;
  found : string;
begin
  map := TMapChest.Create('x', 'X marks the spot');
  try
    map.GetTreasure('x', found);
    TapAssertTrue(Self, 'right password gives the map', 'X marks the spot', found);
  finally
    map.Free;
  end;
end;

procedure TreasureChestTest.right_password_gives_the_gem;
var
  chest : TGemChest;
  gem : TGem;
begin
  chest := TGemChest.Create('shiny', MakeGem('ruby', 12));
  try
    chest.GetTreasure('shiny', gem);
    TapAssertTrue(Self, 'right password gives the gem', 'ruby', gem.Name);
  finally
    chest.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_does_not_open_the_chest;
var
  gold : TGoldChest;
  amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    TapAssertTrue(Self, 'wrong password does not open the chest', false, gold.GetTreasure('abracadabra', amount));
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_gives_no_gold;
var
  gold : TGoldChest;
  amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    amount := 5;
    gold.GetTreasure('abracadabra', amount);
    TapAssertTrue(Self, 'wrong password gives no gold', 0, amount);
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_gives_an_empty_string;
var
  map : TMapChest;
  found : string;
begin
  map := TMapChest.Create('x', 'X marks the spot');
  try
    found := 'a guess';
    map.GetTreasure('y', found);
    TapAssertTrue(Self, 'wrong password gives an empty string', '', found);
  finally
    map.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_gives_an_empty_gem;
var
  chest : TGemChest;
  gem : TGem;
begin
  chest := TGemChest.Create('shiny', MakeGem('ruby', 12));
  try
    gem := MakeGem('glass', 1);
    chest.GetTreasure('dull', gem);
    TapAssertTrue(Self, 'wrong password gives an empty gem', 0, gem.Carats);
  finally
    chest.Free;
  end;
end;

procedure TreasureChestTest.passwords_are_case_sensitive;
var
  gold : TGoldChest;
  amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    TapAssertTrue(Self, 'passwords are case-sensitive', false, gold.GetTreasure('Open Sesame', amount));
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.each_chest_keeps_its_own_treasure;
var
  gold : TGoldChest;
  other : TGoldChest;
  amount : integer;
begin
  other := nil;
  gold := TGoldChest.Create('open sesame', 1000);
  try
    other := TGoldChest.Create('please', 7);
    gold.GetTreasure('open sesame', amount);
    TapAssertTrue(Self, 'each chest keeps its own treasure', 1000, amount);
  finally
    other.Free;
    gold.Free;
  end;
end;

// Task 2: Swap the treasure

procedure TreasureChestTest.swap_with_the_right_password;
var
  gold : TGoldChest;
  coins : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    coins := 50;
    TapAssertTrue(Self, 'swap with the right password', true, gold.SwapTreasure('open sesame', coins));
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.swap_gives_back_the_old_treasure;
var
  gold : TGoldChest;
  coins : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    coins := 50;
    gold.SwapTreasure('open sesame', coins);
    TapAssertTrue(Self, 'swap gives back the old treasure', 1000, coins);
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.swap_locks_the_new_treasure_in_the_chest;
var
  gold : TGoldChest;
  coins, amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    coins := 50;
    gold.SwapTreasure('open sesame', coins);
    gold.GetTreasure('open sesame', amount);
    TapAssertTrue(Self, 'swap locks the new treasure in the chest', 50, amount);
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.swap_a_map;
var
  map : TMapChest;
  found : string;
begin
  map := TMapChest.Create('x', 'X marks the spot');
  try
    found := 'a new map';
    map.SwapTreasure('x', found);
    TapAssertTrue(Self, 'swap a map', 'X marks the spot', found);
  finally
    map.Free;
  end;
end;

procedure TreasureChestTest.swap_a_gem;
var
  chest : TGemChest;
  gem : TGem;
begin
  chest := TGemChest.Create('shiny', MakeGem('ruby', 12));
  try
    gem := MakeGem('emerald', 5);
    chest.SwapTreasure('shiny', gem);
    TapAssertTrue(Self, 'swap a gem', 'ruby', gem.Name);
  finally
    chest.Free;
  end;
end;

procedure TreasureChestTest.swap_with_the_wrong_password;
var
  gold : TGoldChest;
  coins : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    coins := 50;
    TapAssertTrue(Self, 'swap with the wrong password', false, gold.SwapTreasure('abracadabra', coins));
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_leaves_the_coins;
var
  gold : TGoldChest;
  coins : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    coins := 50;
    gold.SwapTreasure('abracadabra', coins);
    TapAssertTrue(Self, 'wrong password leaves the coins', 50, coins);
  finally
    gold.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_leaves_the_chest;
var
  gold : TGoldChest;
  coins, amount : integer;
begin
  gold := TGoldChest.Create('open sesame', 1000);
  try
    coins := 50;
    gold.SwapTreasure('abracadabra', coins);
    gold.GetTreasure('open sesame', amount);
    TapAssertTrue(Self, 'wrong password leaves the chest', 1000, amount);
  finally
    gold.Free;
  end;
end;

// Task 3: Copy the treasure

procedure TreasureChestTest.three_copies_of_the_gold;
var
  gold : TGoldChest;
  copies : TGoldChest.TTreasures;
begin
  copies := nil;
  gold := TGoldChest.Create('open sesame', 1000);
  try
    copies := gold.Copies('open sesame', 3);
    TapAssertTrue(Self, 'three copies of the gold', 3, copies.Count);
  finally
    copies.Free;
    gold.Free;
  end;
end;

procedure TreasureChestTest.copies_hold_the_gold;
var
  gold : TGoldChest;
  copies : TGoldChest.TTreasures;
begin
  copies := nil;
  gold := TGoldChest.Create('open sesame', 1000);
  try
    copies := gold.Copies('open sesame', 3);
    TapAssertTrue(Self, 'copies hold the gold', 1000, copies[2]);
  finally
    copies.Free;
    gold.Free;
  end;
end;

procedure TreasureChestTest.copies_of_the_map;
var
  map : TMapChest;
  copies : TMapChest.TTreasures;
begin
  copies := nil;
  map := TMapChest.Create('x', 'X marks the spot');
  try
    copies := map.Copies('x', 2);
    TapAssertTrue(Self, 'copies of the map', 'X marks the spot', copies[1]);
  finally
    copies.Free;
    map.Free;
  end;
end;

procedure TreasureChestTest.copies_of_the_gem;
var
  chest : TGemChest;
  copies : TGemChest.TTreasures;
begin
  copies := nil;
  chest := TGemChest.Create('shiny', MakeGem('ruby', 12));
  try
    copies := chest.Copies('shiny', 4);
    TapAssertTrue(Self, 'copies of the gem', 12, copies[3].Carats);
  finally
    copies.Free;
    chest.Free;
  end;
end;

procedure TreasureChestTest.no_copies;
var
  gold : TGoldChest;
  copies : TGoldChest.TTreasures;
begin
  copies := nil;
  gold := TGoldChest.Create('open sesame', 1000);
  try
    copies := gold.Copies('open sesame', 0);
    TapAssertTrue(Self, 'no copies', 0, copies.Count);
  finally
    copies.Free;
    gold.Free;
  end;
end;

procedure TreasureChestTest.wrong_password_gives_no_copies;
var
  gold : TGoldChest;
  copies : TGoldChest.TTreasures;
begin
  copies := nil;
  gold := TGoldChest.Create('open sesame', 1000);
  try
    copies := gold.Copies('abracadabra', 3);
    TapAssertTrue(Self, 'wrong password gives no copies', 0, copies.Count);
  finally
    copies.Free;
    gold.Free;
  end;
end;

initialization
RegisterTest(TreasureChestTest);

end.
