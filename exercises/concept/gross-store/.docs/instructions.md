# Instructions

A friend of yours has an old wholesale store called **Gross Store**.
The name comes from the quantities of the items that the store sells: they are all counted in [gross units][wiki-gross].
Your friend has asked you to write a point of sale system for the store.

First, you will build a prototype, which records only the quantities.
Your friend gave you a list of the units of measurement:

| Unit                 | Quantity |
| -------------------- | -------- |
| `quarter_of_a_dozen` | 3        |
| `half_of_a_dozen`    | 6        |
| `dozen`              | 12       |
| `small_gross`        | 120      |
| `gross`              | 144      |
| `great_gross`        | 1728     |

The unit `GrossStore` already declares the type `TQuantities`, a dictionary from `string` keys to `integer` values, which you will use for both the units and the customers' bills.

## 1. Store the units of measurement

Write the function `Units`, which takes no parameters, and returns a new `TQuantities` holding the six units of measurement above, from each unit's name to its quantity.
The caller frees the dictionary.

```pascal
units := Units;
units['dozen'] // => 12
units.Count    // => 6
```

## 2. Create a new customer bill

Write the function `NewBill`, which takes no parameters, and returns a new, empty `TQuantities` for a customer's bill.
The bill will map each item's name to its quantity.

```pascal
bill := NewBill;
bill.Count // => 0
```

## 3. Add an item to the customer bill

Write the function `AddItem`, which takes a customer's bill, `bill`, the units, `units`, both `TQuantities`, and an item's name, `item`, and a unit's name, `unitName`, both `string`s.
It returns a `boolean`:

- if `unitName` is not in `units`, return `false`, and leave the bill unchanged;
- if the item is already in the bill, add the unit's quantity to it;
- otherwise, add the item to the bill, with the unit's quantity;
- in both of these cases, return `true`.

```pascal
bill := NewBill;
units := Units;
AddItem(bill, units, 'carrot', 'dozen') // => true
bill['carrot']                          // => 12
AddItem(bill, units, 'carrot', 'bag')   // => false
```

## 4. Remove an item from the customer bill

Write the function `RemoveItem`, which takes the same parameters as `AddItem`, and returns a `boolean`:

- if `item` is not in the bill, return `false`;
- if `unitName` is not in `units`, return `false`;
- if the new quantity would be less than `0`, return `false`;
- if the new quantity is `0`, remove the item from the bill, and return `true`;
- otherwise, take the unit's quantity away from the item's quantity, and return `true`.

Whenever it returns `false`, it leaves the bill unchanged.

```pascal
bill := NewBill;
units := Units;
RemoveItem(bill, units, 'carrot', 'dozen') // => false: there are no carrots in the bill
AddItem(bill, units, 'carrot', 'dozen');
RemoveItem(bill, units, 'carrot', 'dozen') // => true
bill.ContainsKey('carrot')                 // => false
```

## 5. Return the quantity of an item in the customer bill

Write the function `GetItem`, which takes a customer's bill, `bill`, a `TQuantities`, an item's name, `item`, a `string`, and an `out` parameter, `quantity`, an `integer`.
It returns a `boolean`:

- if `item` is in the bill, return `true`, and set `quantity` to its quantity;
- otherwise, return `false`, and set `quantity` to `0`.

```pascal
GetItem(bill, 'carrot', quantity) // => true, and quantity is 12
GetItem(bill, 'grapes', quantity) // => false, and quantity is 0
```

[wiki-gross]: https://en.wikipedia.org/wiki/Gross_(unit)
