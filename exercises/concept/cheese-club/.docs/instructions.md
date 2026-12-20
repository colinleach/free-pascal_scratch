# Instructions

We are starting a cheese club, which will choose new cheeses to offer our cheese-loving customers based on their tastes.

New members fill out a survey, rating each of a list of cheeses from 1 to 5 stars.
It turns out that some customers are *emphatic*: they rate every cheese either 1 or 5, with nothing in between.
Their ratings would mislead the club's main algorithm, so they are handled separately.
You are asked to write some routines to wrangle their data.

Each customer is represented by their ratings, with one rating for each cheese, in the same order for every customer.
The file already declares types for a customer's ratings and for a list of customers, and three procedural types:

```pascal
type
  TRatings = array of integer;
  TCustomers = array of TRatings;

  TRatingTest = function(const rating : integer) : boolean;
  TCustomerTest = function(const ratings : TRatings) : boolean;
  TRatingChange = function(const rating : integer) : integer;
```

Tasks 1 to 3 each ask first for a general routine that takes another routine as an argument, then for a routine of the cheese club that uses it.

## 1. Classify customers

Complete the `Every` function, which takes a customer's ratings, `ratings`, a `TRatings`, and a test, `test`, a `TRatingTest`.
It returns `true` if `test` gives `true` for every rating, and `false` otherwise.
With no ratings at all, there is no rating that fails the test, so it returns `true`.

```pascal
function IsPositive(const rating : integer) : boolean;
begin
  result := rating > 0;
end;

Every([2, 3, 4], @IsPositive) // => true
Every([2, 0, 4], @IsPositive) // => false
Every([], @IsPositive)        // => true
```

Then complete the `IsEmphatic` function, which takes a customer's ratings, `ratings`, a `TRatings`.
It returns `true` if every rating is either 1 or 5, and `false` otherwise.
Use `Every`, with a test function of your own.

```pascal
IsEmphatic([2, 3, 4, 4, 1]) // => false
IsEmphatic([1, 5, 5, 1, 5]) // => true
```

## 2. Pick out the emphatic customers

Complete the `Filter` function, which takes a list of customers, `customers`, a `TCustomers`, and a test, `keep`, a `TCustomerTest`.
It returns a `TCustomers` of the customers for which `keep` gives `true`, in their original order.

```pascal
function HasTwoRatings(const ratings : TRatings) : boolean;
begin
  result := Length(ratings) = 2;
end;

Filter([[1, 2], [3], [4, 5]], @HasTwoRatings) // => [[1, 2], [4, 5]]
```

Then complete the `Emphatics` function, which takes a list of customers, `customers`, a `TCustomers`.
It returns a `TCustomers` of the customers who are emphatic, in their original order.
Use `Filter`.

```pascal
Emphatics([[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]])
// => [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]
```

## 3. Change ratings to binary

Emphatic customers use only ratings of 1 and 5, so it is more convenient to change these to 0 and 1.

Complete the `Map` function, which takes a customer's ratings, `ratings`, a `TRatings`, and a function, `change`, a `TRatingChange`.
It returns a new `TRatings`, with `change` applied to each rating, and leaves `ratings` unchanged.

```pascal
function Doubled(const rating : integer) : integer;
begin
  result := 2 * rating;
end;

Map([1, 2, 3], @Doubled) // => [2, 4, 6]
```

Then complete the `ToBinary` function, which takes an emphatic customer's ratings, `ratings`, a `TRatings`.
It returns a new `TRatings`, with each 1 changed to 0, and each 5 changed to 1.
Use `Map`.

```pascal
ToBinary([1, 1, 5, 5, 1]) // => [0, 0, 1, 1, 0]
```

## 4. Make a matrix of ratings

The club's algorithms take a *matrix*: an array of rows, one row of binary ratings for each customer.

Complete the `ToBinaryMatrix` function, which takes a list of emphatic customers, `customers`, a `TCustomers`.
It returns the matrix, a `TCustomers`, with each customer's ratings changed to binary.

```pascal
ToBinaryMatrix([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]])
// => [[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]]
```
