unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  ElysesEnchantmentsTest = class(TTestCase)
  published
    // Task 1: Retrieve a card from a stack
    procedure get_the_first_card;
    procedure get_the_middle_card;
    procedure get_the_last_card;
    procedure get_a_card_from_the_instructions;
    // Task 2: Exchange a card in the stack
    procedure replace_the_first_card_with_a_7;
    procedure replace_the_middle_card_with_a_5;
    procedure replace_the_last_card_with_a_7;
    procedure replace_a_card_from_the_instructions;
    procedure set_item_leaves_the_given_stack_unchanged;
    // Task 3: Insert a card at the top of the stack
    procedure insert_onto_an_empty_stack;
    procedure insert_a_second_card_at_the_top;
    procedure insert_a_third_card_at_the_top;
    procedure insert_a_fourth_card_at_the_top;
    procedure insert_a_different_fourth_card_at_the_top;
    procedure insert_a_fifth_card_at_the_top;
    // Task 4: Remove a card from the stack
    procedure remove_the_card_at_the_bottom;
    procedure remove_the_card_at_the_top;
    procedure remove_the_second_card;
    procedure remove_the_only_card;
    procedure remove_the_middle_card_of_five;
    procedure remove_item_leaves_the_given_stack_unchanged;
    // Task 5: Remove the top card from the stack
    procedure remove_the_top_card_when_it_is_the_only_card;
    procedure remove_the_top_card_from_three_cards;
    procedure remove_the_top_card_from_five_cards;
    // Task 6: Insert a card at the bottom of the stack
    procedure insert_under_an_empty_stack;
    procedure insert_a_second_card_at_the_bottom;
    procedure insert_a_third_card_at_the_bottom;
    procedure insert_a_fourth_card_at_the_bottom;
    procedure insert_a_different_fourth_card_at_the_bottom;
    procedure insert_a_fifth_card_at_the_bottom;
    procedure insert_at_bottom_leaves_the_given_stack_unchanged;
    // Task 7: Remove a card from the bottom of the stack
    procedure remove_the_bottom_card_when_it_is_the_only_card;
    procedure remove_the_bottom_card_from_three_cards;
    procedure remove_the_bottom_card_from_five_cards;
    // Task 8: Check the size of the stack
    procedure empty_stack_and_size_0;
    procedure empty_stack_and_size_1;
    procedure one_card_and_size_0;
    procedure one_card_and_size_1;
    procedure one_card_and_size_2;
    procedure four_cards_and_size_3;
    procedure four_cards_and_size_4;
    procedure four_cards_and_size_15;
    procedure five_cards_and_size_4;
  end;

implementation

uses ElysesEnchantments;

// Task 1: Retrieve a card from a stack

procedure ElysesEnchantmentsTest.get_the_first_card;
begin
  TapAssertTrue(Self, 'get the first card', 1, ElysesEnchantments.GetItem([1, 2, 3], 0));
end;

procedure ElysesEnchantmentsTest.get_the_middle_card;
begin
  TapAssertTrue(Self, 'get the middle card', 5, ElysesEnchantments.GetItem([4, 5, 6], 1));
end;

procedure ElysesEnchantmentsTest.get_the_last_card;
begin
  TapAssertTrue(Self, 'get the last card', 7, ElysesEnchantments.GetItem([9, 8, 7], 2));
end;

procedure ElysesEnchantmentsTest.get_a_card_from_the_instructions;
begin
  TapAssertTrue(Self, 'get a card from the instructions', 4, ElysesEnchantments.GetItem([1, 2, 4, 1], 2));
end;

// Task 2: Exchange a card in the stack

procedure ElysesEnchantmentsTest.replace_the_first_card_with_a_7;
begin
  TapAssertTrue(Self, 'replace the first card with a 7', [7, 2, 3], ElysesEnchantments.SetItem([1, 2, 3], 0, 7));
end;

procedure ElysesEnchantmentsTest.replace_the_middle_card_with_a_5;
begin
  TapAssertTrue(Self, 'replace the middle card with a 5', [2, 5, 2], ElysesEnchantments.SetItem([2, 2, 2], 1, 5));
end;

procedure ElysesEnchantmentsTest.replace_the_last_card_with_a_7;
begin
  TapAssertTrue(Self, 'replace the last card with a 7', [7, 7, 7], ElysesEnchantments.SetItem([7, 7, 6], 2, 7));
end;

procedure ElysesEnchantmentsTest.replace_a_card_from_the_instructions;
begin
  TapAssertTrue(Self, 'replace a card from the instructions', [1, 2, 6, 1], ElysesEnchantments.SetItem([1, 2, 4, 1], 2, 6));
end;

procedure ElysesEnchantmentsTest.set_item_leaves_the_given_stack_unchanged;
var
  stack : TStack;
begin
  stack := [1, 2, 4, 1];
  ElysesEnchantments.SetItem(stack, 2, 6);
  TapAssertTrue(Self, 'set item leaves the given stack unchanged', [1, 2, 4, 1], stack);
end;

// Task 3: Insert a card at the top of the stack

procedure ElysesEnchantmentsTest.insert_onto_an_empty_stack;
begin
  TapAssertTrue(Self, 'insert onto an empty stack', [3], ElysesEnchantments.InsertItemAtTop([], 3));
end;

procedure ElysesEnchantmentsTest.insert_a_second_card_at_the_top;
begin
  TapAssertTrue(Self, 'insert a second card at the top', [1, 5], ElysesEnchantments.InsertItemAtTop([1], 5));
end;

procedure ElysesEnchantmentsTest.insert_a_third_card_at_the_top;
begin
  TapAssertTrue(Self, 'insert a third card at the top', [1, 5, 9], ElysesEnchantments.InsertItemAtTop([1, 5], 9));
end;

procedure ElysesEnchantmentsTest.insert_a_fourth_card_at_the_top;
begin
  TapAssertTrue(Self, 'insert a fourth card at the top', [1, 5, 9, 2], ElysesEnchantments.InsertItemAtTop([1, 5, 9], 2));
end;

procedure ElysesEnchantmentsTest.insert_a_different_fourth_card_at_the_top;
begin
  TapAssertTrue(Self, 'insert a different fourth card at the top', [1, 5, 9, 8], ElysesEnchantments.InsertItemAtTop([1, 5, 9], 8));
end;

procedure ElysesEnchantmentsTest.insert_a_fifth_card_at_the_top;
begin
  TapAssertTrue(Self, 'insert a fifth card at the top', [5, 9, 7, 1, 8], ElysesEnchantments.InsertItemAtTop([5, 9, 7, 1], 8));
end;

// Task 4: Remove a card from the stack

procedure ElysesEnchantmentsTest.remove_the_card_at_the_bottom;
begin
  TapAssertTrue(Self, 'remove the card at the bottom', [2, 3, 4], ElysesEnchantments.RemoveItem([1, 2, 3, 4], 0));
end;

procedure ElysesEnchantmentsTest.remove_the_card_at_the_top;
begin
  TapAssertTrue(Self, 'remove the card at the top', [1, 2, 3], ElysesEnchantments.RemoveItem([1, 2, 3, 4], 3));
end;

procedure ElysesEnchantmentsTest.remove_the_second_card;
begin
  TapAssertTrue(Self, 'remove the second card', [1, 3, 4], ElysesEnchantments.RemoveItem([1, 2, 3, 4], 1));
end;

procedure ElysesEnchantmentsTest.remove_the_only_card;
begin
  TapAssertTrue(Self, 'remove the only card', [], ElysesEnchantments.RemoveItem([5], 0));
end;

procedure ElysesEnchantmentsTest.remove_the_middle_card_of_five;
begin
  TapAssertTrue(Self, 'remove the middle card of five', [3, 2, 4, 8], ElysesEnchantments.RemoveItem([3, 2, 6, 4, 8], 2));
end;

procedure ElysesEnchantmentsTest.remove_item_leaves_the_given_stack_unchanged;
var
  stack : TStack;
begin
  stack := [1, 2, 4, 1];
  ElysesEnchantments.RemoveItem(stack, 1);
  TapAssertTrue(Self, 'remove item leaves the given stack unchanged', [1, 2, 4, 1], stack);
end;

// Task 5: Remove the top card from the stack

procedure ElysesEnchantmentsTest.remove_the_top_card_when_it_is_the_only_card;
begin
  TapAssertTrue(Self, 'remove the top card when it is the only card', [], ElysesEnchantments.RemoveItemFromTop([1]));
end;

procedure ElysesEnchantmentsTest.remove_the_top_card_from_three_cards;
begin
  TapAssertTrue(Self, 'remove the top card from three cards', [1, 2], ElysesEnchantments.RemoveItemFromTop([1, 2, 3]));
end;

procedure ElysesEnchantmentsTest.remove_the_top_card_from_five_cards;
begin
  TapAssertTrue(Self, 'remove the top card from five cards', [3, 2, 6, 4], ElysesEnchantments.RemoveItemFromTop([3, 2, 6, 4, 8]));
end;

// Task 6: Insert a card at the bottom of the stack

procedure ElysesEnchantmentsTest.insert_under_an_empty_stack;
begin
  TapAssertTrue(Self, 'insert under an empty stack', [3], ElysesEnchantments.InsertItemAtBottom([], 3));
end;

procedure ElysesEnchantmentsTest.insert_a_second_card_at_the_bottom;
begin
  TapAssertTrue(Self, 'insert a second card at the bottom', [5, 1], ElysesEnchantments.InsertItemAtBottom([1], 5));
end;

procedure ElysesEnchantmentsTest.insert_a_third_card_at_the_bottom;
begin
  TapAssertTrue(Self, 'insert a third card at the bottom', [9, 5, 1], ElysesEnchantments.InsertItemAtBottom([5, 1], 9));
end;

procedure ElysesEnchantmentsTest.insert_a_fourth_card_at_the_bottom;
begin
  TapAssertTrue(Self, 'insert a fourth card at the bottom', [2, 9, 5, 1], ElysesEnchantments.InsertItemAtBottom([9, 5, 1], 2));
end;

procedure ElysesEnchantmentsTest.insert_a_different_fourth_card_at_the_bottom;
begin
  TapAssertTrue(Self, 'insert a different fourth card at the bottom', [8, 9, 5, 1], ElysesEnchantments.InsertItemAtBottom([9, 5, 1], 8));
end;

procedure ElysesEnchantmentsTest.insert_a_fifth_card_at_the_bottom;
begin
  TapAssertTrue(Self, 'insert a fifth card at the bottom', [8, 5, 9, 7, 1], ElysesEnchantments.InsertItemAtBottom([5, 9, 7, 1], 8));
end;

procedure ElysesEnchantmentsTest.insert_at_bottom_leaves_the_given_stack_unchanged;
var
  stack : TStack;
begin
  stack := [1, 2, 4, 1];
  ElysesEnchantments.InsertItemAtBottom(stack, 8);
  TapAssertTrue(Self, 'insert at bottom leaves the given stack unchanged', [1, 2, 4, 1], stack);
end;

// Task 7: Remove a card from the bottom of the stack

procedure ElysesEnchantmentsTest.remove_the_bottom_card_when_it_is_the_only_card;
begin
  TapAssertTrue(Self, 'remove the bottom card when it is the only card', [], ElysesEnchantments.RemoveItemAtBottom([1]));
end;

procedure ElysesEnchantmentsTest.remove_the_bottom_card_from_three_cards;
begin
  TapAssertTrue(Self, 'remove the bottom card from three cards', [2, 3], ElysesEnchantments.RemoveItemAtBottom([1, 2, 3]));
end;

procedure ElysesEnchantmentsTest.remove_the_bottom_card_from_five_cards;
begin
  TapAssertTrue(Self, 'remove the bottom card from five cards', [5, 9, 7, 1], ElysesEnchantments.RemoveItemAtBottom([8, 5, 9, 7, 1]));
end;

// Task 8: Check the size of the stack

procedure ElysesEnchantmentsTest.empty_stack_and_size_0;
begin
  TapAssertTrue(Self, 'empty stack and size 0', true, ElysesEnchantments.CheckSizeOfStack([], 0));
end;

procedure ElysesEnchantmentsTest.empty_stack_and_size_1;
begin
  TapAssertTrue(Self, 'empty stack and size 1', false, ElysesEnchantments.CheckSizeOfStack([], 1));
end;

procedure ElysesEnchantmentsTest.one_card_and_size_0;
begin
  TapAssertTrue(Self, 'one card and size 0', false, ElysesEnchantments.CheckSizeOfStack([7], 0));
end;

procedure ElysesEnchantmentsTest.one_card_and_size_1;
begin
  TapAssertTrue(Self, 'one card and size 1', true, ElysesEnchantments.CheckSizeOfStack([7], 1));
end;

procedure ElysesEnchantmentsTest.one_card_and_size_2;
begin
  TapAssertTrue(Self, 'one card and size 2', false, ElysesEnchantments.CheckSizeOfStack([7], 2));
end;

procedure ElysesEnchantmentsTest.four_cards_and_size_3;
begin
  TapAssertTrue(Self, 'four cards and size 3', false, ElysesEnchantments.CheckSizeOfStack([2, 4, 6, 8], 3));
end;

procedure ElysesEnchantmentsTest.four_cards_and_size_4;
begin
  TapAssertTrue(Self, 'four cards and size 4', true, ElysesEnchantments.CheckSizeOfStack([2, 4, 6, 8], 4));
end;

procedure ElysesEnchantmentsTest.four_cards_and_size_15;
begin
  TapAssertTrue(Self, 'four cards and size 15', false, ElysesEnchantments.CheckSizeOfStack([2, 4, 6, 8], 15));
end;

procedure ElysesEnchantmentsTest.five_cards_and_size_4;
begin
  TapAssertTrue(Self, 'five cards and size 4', false, ElysesEnchantments.CheckSizeOfStack([3, 2, 6, 4, 8], 4));
end;

initialization
RegisterTest(ElysesEnchantmentsTest);

end.
