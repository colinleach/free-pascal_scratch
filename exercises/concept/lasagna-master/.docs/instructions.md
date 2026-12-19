# Instructions

In this exercise, you will write some more code to help you prepare and cook a brilliant lasagna from your favorite cookbook.

You have five tasks.
The first is about how long the preparation will take, the next three are about the ingredients, and the last brings the first two together.

A lasagna is made of layers.
In this exercise, the layers are an array of strings, such as `'sauce'`, `'noodles'`, `'meat'` and `'mozzarella'`, passed as an open array parameter, `layers`.
Lists of ingredients are arrays of strings too.

The file `LasagnaMaster.pas` already declares one function and four procedures, with all their parameters.

## 1. Estimate the preparation time

You have already planned the layers of your next lasagna, and now you want to know how long it will take to prepare them.

Complete the `PreparationTime` function.
It takes the `layers`, and `averageTime`, an `integer`, the average time in minutes to prepare one layer.
It returns the total preparation time in minutes, as an `integer`:

```pascal
PreparationTime(['sauce', 'noodles', 'sauce', 'meat', 'mozzarella', 'noodles'], 3)
// => 18
```

## 2. Compute the amounts of noodles and sauce needed

You also want to make sure that you have enough noodles and sauce.
Each noodle layer, `'noodles'`, needs 50 grams of noodles, and each sauce layer, `'sauce'`, needs 0.2 liters of sauce.

Complete the `Quantities` procedure.
It takes the `layers`, and passes back two results through `out` parameters:

- `noodles`, an `integer`: the grams of noodles needed;
- `sauce`, a `double`: the liters of sauce needed.

```pascal
Quantities(['sauce', 'noodles', 'sauce', 'meat', 'mozzarella', 'noodles'], noodles, sauce);
noodles // => 100
sauce   // => 0.4
```

The amount of sauce is a `double`, so it may be very slightly different from the amount shown, such as `0.6000000000000001` instead of `0.6`; the tests allow for this.

## 3. Add the secret ingredient

A while ago, you visited a friend and ate a lasagna there.
It was amazing, and had something special about it.
Your friend sent you their list of ingredients, and told you that the last item on the list is the "secret ingredient" that made the meal so special.
Now you want to add that secret ingredient to your own recipe.

Complete the `AddSecretIngredient` procedure.
It takes two arrays of strings: `friendsList`, your friend's list of ingredients, and `myList`, your own, as a `var` parameter.
The last item of your list is always `'?'`.
Replace it with the last item of your friend's list, and leave the rest of your list as it was:

```pascal
// myList holds ('noodles', 'meat', 'sauce', 'mozzarella', '?')
AddSecretIngredient(['noodles', 'sauce', 'mozzarella', 'kampot pepper'], myList);
// myList now holds ('noodles', 'meat', 'sauce', 'mozzarella', 'kampot pepper')
```

## 4. Scale the recipe

The amounts in your cookbook make only enough lasagna for two portions.
Next time you want to cook for more people, so you need the amounts for a different number of portions.

Complete the `ScaleRecipe` procedure.
It takes:

- `amounts`, an array of `double` amounts for two portions;
- `portions`, an `integer`, the number of portions you want to cook;
- `scaled`, an `out` array of `double`, of the same length as `amounts`, to fill with the amounts for that number of portions.

You want to keep the original recipe, so `amounts` must not change.

```pascal
// scaled is an array of 3 doubles
ScaleRecipe([1.2, 3.6, 10.5], 4, scaled);
// scaled now holds (2.4, 7.2, 21.0)
```

## 5. Plan the lasagna

Before you start, you want everything you need to know about a lasagna in one place.

Complete the `PlanLasagna` procedure.
It takes the `layers`, and passes back three results through `out` parameters:

- `prepTime`, an `integer`: the preparation time in minutes, at the usual average of 2 minutes per layer;
- `noodles`, an `integer`: the grams of noodles needed;
- `sauce`, a `double`: the liters of sauce needed.

Use your function and procedure from tasks 1 and 2 to do the work.

```pascal
PlanLasagna(['noodles', 'sauce', 'noodles'], prepTime, noodles, sauce);
prepTime // => 6
noodles  // => 100
sauce    // => 0.2
```
