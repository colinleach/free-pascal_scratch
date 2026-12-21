# Instructions

In this exercise you are going to write a generic, and magical, treasure chest, to store some treasure.
The treasure can be anything: gold coins, a map, a gem.
Whatever it is, the chest keeps it safe behind a password.

The unit already declares the generic class `TTreasureChest<T>`, where `T` is the type of the treasure, with the methods you will write.
It also declares `TTreasures`, a `TList` of treasures, which task 3 needs.
`TTreasures` is declared inside the class, in a nested `type` section, because it uses `T`.
The tests specialize it for several types of treasure, such as:

```pascal
type
  TGoldChest = specialize TTreasureChest<integer>;
  TMapChest = specialize TTreasureChest<string>;
```

## 1. Lock the treasure in the chest, and open it

Add the fields the chest needs to its `private` section, and write the constructor `Create`, which takes the password, a `string`, and the treasure, of type `T`.

Then write the method `GetTreasure`, which takes a password attempt, a `string`, and an `out` parameter `treasure`, of type `T`.
If the attempt is exactly the password, it sets `treasure` to the treasure in the chest, and returns `true`.
Otherwise it sets `treasure` to the default value of type `T`, and returns `false`.

```pascal
gold := TGoldChest.Create('open sesame', 1000);
gold.GetTreasure('open sesame', amount) // => true, and amount is 1000
gold.GetTreasure('abracadabra', amount) // => false, and amount is 0
```

## 2. Swap the treasure

Write the method `SwapTreasure`, which takes a password attempt, a `string`, and a `var` parameter `treasure`, of type `T`.
If the attempt is the password, it puts `treasure` in the chest, sets `treasure` to the treasure that was in the chest before, and returns `true`.
Otherwise it changes nothing, and returns `false`.

```pascal
gold := TGoldChest.Create('open sesame', 1000);
coins := 50;
gold.SwapTreasure('open sesame', coins) // => true, and coins is 1000
gold.GetTreasure('open sesame', amount) // => true, and amount is 50
```

## 3. Copy the treasure

The chest is magical: it can make copies of its treasure.

Write the method `Copies`, which takes a password attempt, a `string`, and a `count`, an `integer`, and returns a new `TTreasures` list.
If the attempt is the password, the list holds `count` copies of the treasure.
Otherwise the list is empty.
The caller frees the list.

```pascal
map := TMapChest.Create('x', 'X marks the spot');
copies := map.Copies('x', 2);
copies.Count // => 2
copies[1]    // => 'X marks the spot'
copies.Free;
copies := map.Copies('y', 2);
copies.Count // => 0
copies.Free;
```
