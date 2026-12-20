unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  GrossStoreTest = class(TTestCase)
  published
    // Task 1: Store the units of measurement
    procedure units_has_six_entries;
    procedure quarter_of_a_dozen_is_3;
    procedure half_of_a_dozen_is_6;
    procedure dozen_is_12;
    procedure small_gross_is_120;
    procedure gross_is_144;
    procedure great_gross_is_1728;
    // Task 2: Create a new customer bill
    procedure new_bill_is_empty;
    procedure new_bill_has_no_carrots;
    procedure each_new_bill_is_a_new_dictionary;
    // Task 3: Add an item to the customer bill
    procedure add_an_item_with_a_valid_unit;
    procedure added_item_has_the_unit_quantity;
    procedure add_an_item_with_an_invalid_unit;
    procedure invalid_unit_leaves_the_bill_empty;
    procedure unit_names_are_case_sensitive;
    procedure adding_an_item_twice_adds_the_quantities;
    procedure different_items_are_kept_apart;
    procedure units_are_unchanged_by_adding;
    // Task 4: Remove an item from the customer bill
    procedure remove_an_item_not_in_the_bill;
    procedure remove_with_an_invalid_unit;
    procedure invalid_unit_leaves_the_quantity_unchanged;
    procedure remove_more_than_the_bill_has;
    procedure removing_too_much_leaves_the_quantity;
    procedure remove_part_of_an_item;
    procedure removing_part_reduces_the_quantity;
    procedure remove_all_of_an_item;
    procedure removing_all_removes_the_item;
    // Task 5: Return the quantity of an item in the customer bill
    procedure get_an_item_in_the_bill;
    procedure get_the_quantity_of_an_item;
    procedure get_an_item_not_in_the_bill;
    procedure missing_item_has_quantity_0;
  end;

implementation

uses GrossStore;

// Task 1: Store the units of measurement

procedure GrossStoreTest.units_has_six_entries;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'units has six entries', 6, units.Count);
  finally
    units.Free;
  end;
end;

procedure GrossStoreTest.quarter_of_a_dozen_is_3;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'quarter of a dozen is 3', 3, units['quarter_of_a_dozen']);
  finally
    units.Free;
  end;
end;

procedure GrossStoreTest.half_of_a_dozen_is_6;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'half of a dozen is 6', 6, units['half_of_a_dozen']);
  finally
    units.Free;
  end;
end;

procedure GrossStoreTest.dozen_is_12;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'dozen is 12', 12, units['dozen']);
  finally
    units.Free;
  end;
end;

procedure GrossStoreTest.small_gross_is_120;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'small gross is 120', 120, units['small_gross']);
  finally
    units.Free;
  end;
end;

procedure GrossStoreTest.gross_is_144;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'gross is 144', 144, units['gross']);
  finally
    units.Free;
  end;
end;

procedure GrossStoreTest.great_gross_is_1728;
var
  units : TQuantities;
begin
  units := GrossStore.Units;
  try
    TapAssertTrue(Self, 'great gross is 1728', 1728, units['great_gross']);
  finally
    units.Free;
  end;
end;

// Task 2: Create a new customer bill

procedure GrossStoreTest.new_bill_is_empty;
var
  bill : TQuantities;
begin
  bill := GrossStore.NewBill;
  try
    TapAssertTrue(Self, 'new bill is empty', 0, bill.Count);
  finally
    bill.Free;
  end;
end;

procedure GrossStoreTest.new_bill_has_no_carrots;
var
  bill : TQuantities;
begin
  bill := GrossStore.NewBill;
  try
    TapAssertTrue(Self, 'new bill has no carrots', false, bill.ContainsKey('carrot'));
  finally
    bill.Free;
  end;
end;

procedure GrossStoreTest.each_new_bill_is_a_new_dictionary;
var
  bill, other : TQuantities;
begin
  other := nil;
  bill := GrossStore.NewBill;
  try
    other := GrossStore.NewBill;
    bill.Add('carrot', 12);
    TapAssertTrue(Self, 'each new bill is a new dictionary', 0, other.Count);
  finally
    other.Free;
    bill.Free;
  end;
end;

// Task 3: Add an item to the customer bill

procedure GrossStoreTest.add_an_item_with_a_valid_unit;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    TapAssertTrue(Self, 'add an item with a valid unit', true, GrossStore.AddItem(bill, units, 'carrot', 'dozen'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.added_item_has_the_unit_quantity;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    GrossStore.AddItem(bill, units, 'carrot', 'dozen');
    TapAssertTrue(Self, 'added item has the unit''s quantity', 12, bill['carrot']);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.add_an_item_with_an_invalid_unit;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    TapAssertTrue(Self, 'add an item with an invalid unit', false, GrossStore.AddItem(bill, units, 'carrot', 'bag'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.invalid_unit_leaves_the_bill_empty;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    GrossStore.AddItem(bill, units, 'carrot', 'bag');
    TapAssertTrue(Self, 'invalid unit leaves the bill empty', 0, bill.Count);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.unit_names_are_case_sensitive;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    TapAssertTrue(Self, 'unit names are case-sensitive', false, GrossStore.AddItem(bill, units, 'carrot', 'Dozen'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.adding_an_item_twice_adds_the_quantities;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    GrossStore.AddItem(bill, units, 'peas', 'quarter_of_a_dozen');
    GrossStore.AddItem(bill, units, 'peas', 'great_gross');
    TapAssertTrue(Self, 'adding an item twice adds the quantities', 1731, bill['peas']);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.different_items_are_kept_apart;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    GrossStore.AddItem(bill, units, 'peas', 'gross');
    GrossStore.AddItem(bill, units, 'onion', 'half_of_a_dozen');
    TapAssertTrue(Self, 'different items are kept apart', 6, bill['onion']);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.units_are_unchanged_by_adding;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    GrossStore.AddItem(bill, units, 'peas', 'gross');
    TapAssertTrue(Self, 'units are unchanged by adding', 144, units['gross']);
  finally
    units.Free;
    bill.Free;
  end;
end;

// Task 4: Remove an item from the customer bill

procedure GrossStoreTest.remove_an_item_not_in_the_bill;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    TapAssertTrue(Self, 'remove an item not in the bill', false, GrossStore.RemoveItem(bill, units, 'carrot', 'dozen'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.remove_with_an_invalid_unit;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 24);
    TapAssertTrue(Self, 'remove with an invalid unit', false, GrossStore.RemoveItem(bill, units, 'carrot', 'bag'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.invalid_unit_leaves_the_quantity_unchanged;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 24);
    GrossStore.RemoveItem(bill, units, 'carrot', 'bag');
    TapAssertTrue(Self, 'invalid unit leaves the quantity unchanged', 24, bill['carrot']);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.remove_more_than_the_bill_has;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 6);
    TapAssertTrue(Self, 'remove more than the bill has', false, GrossStore.RemoveItem(bill, units, 'carrot', 'dozen'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.removing_too_much_leaves_the_quantity;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 6);
    GrossStore.RemoveItem(bill, units, 'carrot', 'dozen');
    TapAssertTrue(Self, 'removing too much leaves the quantity', 6, bill['carrot']);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.remove_part_of_an_item;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 24);
    TapAssertTrue(Self, 'remove part of an item', true, GrossStore.RemoveItem(bill, units, 'carrot', 'dozen'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.removing_part_reduces_the_quantity;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 24);
    GrossStore.RemoveItem(bill, units, 'carrot', 'half_of_a_dozen');
    TapAssertTrue(Self, 'removing part reduces the quantity', 18, bill['carrot']);
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.remove_all_of_an_item;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 12);
    TapAssertTrue(Self, 'remove all of an item', true, GrossStore.RemoveItem(bill, units, 'carrot', 'dozen'));
  finally
    units.Free;
    bill.Free;
  end;
end;

procedure GrossStoreTest.removing_all_removes_the_item;
var
  bill, units : TQuantities;
begin
  units := nil;
  bill := GrossStore.NewBill;
  try
    units := GrossStore.Units;
    bill.Add('carrot', 12);
    GrossStore.RemoveItem(bill, units, 'carrot', 'dozen');
    TapAssertTrue(Self, 'removing all removes the item from the bill', false, bill.ContainsKey('carrot'));
  finally
    units.Free;
    bill.Free;
  end;
end;

// Task 5: Return the quantity of an item in the customer bill

procedure GrossStoreTest.get_an_item_in_the_bill;
var
  bill : TQuantities;
  quantity : integer;
begin
  bill := TQuantities.Create;
  try
    bill.Add('carrot', 12);
    bill.Add('grapes', 3);
    TapAssertTrue(Self, 'get an item in the bill', true, GrossStore.GetItem(bill, 'carrot', quantity));
  finally
    bill.Free;
  end;
end;

procedure GrossStoreTest.get_the_quantity_of_an_item;
var
  bill : TQuantities;
  quantity : integer;
begin
  bill := TQuantities.Create;
  try
    bill.Add('carrot', 12);
    bill.Add('grapes', 3);
    GrossStore.GetItem(bill, 'grapes', quantity);
    TapAssertTrue(Self, 'get the quantity of an item', 3, quantity);
  finally
    bill.Free;
  end;
end;

procedure GrossStoreTest.get_an_item_not_in_the_bill;
var
  bill : TQuantities;
  quantity : integer;
begin
  bill := TQuantities.Create;
  try
    bill.Add('carrot', 12);
    TapAssertTrue(Self, 'get an item not in the bill', false, GrossStore.GetItem(bill, 'grapes', quantity));
  finally
    bill.Free;
  end;
end;

procedure GrossStoreTest.missing_item_has_quantity_0;
var
  bill : TQuantities;
  quantity : integer;
begin
  bill := TQuantities.Create;
  try
    bill.Add('carrot', 12);
    quantity := 99;
    GrossStore.GetItem(bill, 'grapes', quantity);
    TapAssertTrue(Self, 'missing item has quantity 0', 0, quantity);
  finally
    bill.Free;
  end;
end;

initialization
RegisterTest(GrossStoreTest);

end.
