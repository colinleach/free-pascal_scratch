# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.
The file `Lasagna.pas` already declares everything you need, so that it compiles.
But the constant has the wrong value, and each function stops with a placeholder.
Replace them with your own code.

## 1. Set the expected bake time

Correct the value of `ExpectedBakeTime`, a constant holding the number of minutes the lasagna should bake in the oven.
Leave it in the `interface` section, where the tests can see it.

According to the cooking book, lasagna needs to be in the oven for a total of 60 minutes.

```pascal
ExpectedBakeTime
// => 60
```

## 2. Calculate the preparation time in minutes

Complete the `PreparationTime` function, which takes the number of layers you added to the lasagna, as an `integer`.
It returns, as an `integer`, how many minutes you spent preparing the lasagna.
Each layer takes 2 minutes to prepare.

```pascal
PreparationTime(4)
// => 8
```

## 3. Calculate the remaining oven time in minutes

Complete the `RemainingTime` function, which takes the number of minutes the lasagna has already been in the oven, as an `integer`.
It returns, as an `integer`, how many more minutes the lasagna still needs.

```pascal
RemainingTime(50)
// => 10
```

## 4. Calculate the total working time in minutes

Complete the `TotalWorkingTime` function, which takes two `integer` parameters: the number of layers you added to the lasagna, and the number of minutes the lasagna has been in the oven.
It returns, as an `integer`, the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```pascal
TotalWorkingTime(3, 20)
// => 26
```
