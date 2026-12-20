# Hints

## General

- A `TQuantities` is an object, as in the [Classes concept][concept-classes]: it is created with `Create`, and whoever ends up with it must free it.
- The stub's `{$warn ...}` line keeps `Generics.Collections` from failing the compile: leave it in place.

## 1. Store the units of measurement

- Create the dictionary, then `Add` each unit's name and quantity.

## 2. Create a new customer bill

- A new dictionary is already empty.

## 3. Add an item to the customer bill

- `TryGetValue` checks for a key and gets its value in one call.
- Assigning to `bill[item]` raises an exception if `item` is not in the bill yet: add a new item in another way.

## 4. Remove an item from the customer bill

- Check every reason to return `false` before changing the bill.
- `Remove` takes a key out of the dictionary, with its value.

## 5. Return the quantity of an item in the customer bill

- `TryGetValue` already does what this function needs, setting its second argument to `0` for a missing key.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
