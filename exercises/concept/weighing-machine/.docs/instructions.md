# Instructions

In this exercise, you will model a weighing machine that shows weights in kilograms.

The unit `WeighingMachine` already declares the class `TWeighingMachine`, with its constructor, four properties, and a getter or setter method behind each property.
Its `private` section has no fields yet: your job is to add them, and to write the constructor and the methods.

You may keep every method, or change a property to read or write a field directly, as in `read FPrecision`.
If you do, you may delete the method that the property no longer uses, but delete both its heading in the class and its body, or neither.

## 1. Set the precision

Each weighing machine can be built with its own *precision*: the number of digits it shows after the decimal point.

Complete the constructor, `Create`, which takes the precision, an `integer`, and the read-only property `Precision`, which returns it.

```pascal
machine := TWeighingMachine.Create(3);
machine.Precision // => 3
```

## 2. Set the weight

Complete the property `Weight`, a `double`, which can be both set and read.

A weight can never be negative.
Setting `Weight` to a negative value must raise an `EArgumentOutOfRangeException` with the message `'Weight cannot be negative'`, and leave the weight as it was.

```pascal
machine := TWeighingMachine.Create(3);
machine.Weight := 60.5;
machine.Weight // => 60.5

machine.Weight := -10.0; // raises EArgumentOutOfRangeException
machine.Weight // => 60.5
```

## 3. Set the tare adjustment

A *tare adjustment* is a weight that the machine takes away from every weight it shows.
It can be any value, even a negative one.

Complete the property `TareAdjustment`, a `double`, which can be both set and read.

After some thorough testing, it turns out that a fault in the factory makes every weighing machine overestimate weights by `5` kilograms.
So a new machine's tare adjustment must start at `5.0`.

```pascal
machine := TWeighingMachine.Create(3);
machine.TareAdjustment // => 5.0

machine.TareAdjustment := -10.6;
machine.TareAdjustment // => -10.6
```

## 4. Display the weight

Complete the read-only property `DisplayWeight`, which returns a `string`: the weight minus the tare adjustment, rounded to as many digits after the decimal point as the machine's precision, followed by a space and `kg`.

```pascal
machine := TWeighingMachine.Create(3);
machine.Weight := 60.567;
machine.TareAdjustment := 10.0;
machine.DisplayWeight // => '50.567 kg'

machine := TWeighingMachine.Create(1);
machine.Weight := 100.77;
machine.TareAdjustment := 10.0;
machine.DisplayWeight // => '90.8 kg'
```
