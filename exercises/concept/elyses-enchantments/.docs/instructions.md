# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she uses only the cards 1 to 10, so her stack of cards can be held in a dynamic array of integers.
The file already declares a type for it:

```pascal
type
  TStack = array of integer;
```

The position of a card in the stack is its index in the array, starting from 0.
The *bottom* of the stack is the start of the array, at index 0, and the *top* is the end of the array.

Every function takes the stack as a `const` parameter, `stack`, a `TStack`.
A function that changes the stack returns the changed stack as a new `TStack`, and leaves the stack it was given unchanged.

## 1. Retrieve a card from a stack

Complete the `GetItem` function, which takes a stack, `stack`, and a position, `position`, an `integer`, and returns the card at that position, as an `integer`:

```pascal
GetItem([1, 2, 4, 1], 2)
// => 4
```

## 2. Exchange a card in the stack

Perform some sleight of hand and exchange a card.

Complete the `SetItem` function, which takes a stack, `stack`, a position, `position`, and a card, `replacementCard`, both `integer`s.
It returns the stack with the replacement card at that position, in place of the card that was there:

```pascal
SetItem([1, 2, 4, 1], 2, 6)
// => [1, 2, 6, 1]
```

The stack that `SetItem` was given must not change.

## 3. Insert a card at the top of the stack

Make a card appear by putting a new card on the top of the stack.

Complete the `InsertItemAtTop` function, which takes a stack, `stack`, and a card, `newCard`, an `integer`, and returns the stack with the new card at the top:

```pascal
InsertItemAtTop([5, 9, 7, 1], 8)
// => [5, 9, 7, 1, 8]
```

## 4. Remove a card from the stack

Make a card disappear by removing it from the stack.

Complete the `RemoveItem` function, which takes a stack, `stack`, and a position, `position`, an `integer`, and returns the stack without the card at that position:

```pascal
RemoveItem([3, 2, 6, 4, 8], 2)
// => [3, 2, 4, 8]
```

## 5. Remove the top card from the stack

Make a card disappear by removing the card at the top of the stack.

Complete the `RemoveItemFromTop` function, which takes a stack, `stack`, and returns the stack without its top card.
The stack always has at least one card.

```pascal
RemoveItemFromTop([3, 2, 6, 4, 8])
// => [3, 2, 6, 4]
```

## 6. Insert a card at the bottom of the stack

Make a card appear by putting a new card at the bottom of the stack.

Complete the `InsertItemAtBottom` function, which takes a stack, `stack`, and a card, `newCard`, an `integer`, and returns the stack with the new card at the bottom:

```pascal
InsertItemAtBottom([5, 9, 7, 1], 8)
// => [8, 5, 9, 7, 1]
```

## 7. Remove a card from the bottom of the stack

Make a card disappear by removing the card at the bottom of the stack.

Complete the `RemoveItemAtBottom` function, which takes a stack, `stack`, and returns the stack without its bottom card.
The stack always has at least one card.

```pascal
RemoveItemAtBottom([8, 5, 9, 7, 1])
// => [5, 9, 7, 1]
```

## 8. Check the size of the stack

Complete the `CheckSizeOfStack` function, which takes a stack, `stack`, and a number of cards, `stackSize`, an `integer`.
It returns `true` if the stack has exactly that number of cards, and `false` otherwise:

```pascal
CheckSizeOfStack([3, 2, 6, 4, 8], 4)
// => false
```
