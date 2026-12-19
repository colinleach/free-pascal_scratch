# Instructions

Once there was an eccentric programmer living in a strange house with barred windows.
One day they accepted a job from an online job board to build a party robot.
The robot is supposed to greet people and help them to their seats.
The first edition was very technical and showed the programmer's lack of human interaction.
Some of that also made it into the next edition.

All the names and directions in this exercise use only English letters and spaces.

## 1. Welcome a new guest to the party

Implement the `Welcome` function.
It takes a guest's `name`, a `string`, and returns a welcome message:

```pascal
Welcome('Christiane')
// => 'Welcome to my party, Christiane!'
```

## 2. Welcome a new guest whose birthday is today

Implement the `HappyBirthday` function.
It takes the guest's `name`, a `string`, and their `age`, an `integer`, and returns a birthday message.
Unfortunately the programmer is a bit of a show-off, so the robot has to demonstrate its knowledge of every guest's birthday.

```pascal
HappyBirthday('Frank', 58)
// => 'Happy birthday Frank! You are now 58 years old!'
```

## 3. Give directions

Implement the `AssignTable` function, which gives a guest directions to their seat.
It takes five parameters:

- `name`, a `string`: the name of the new guest;
- `table`, an `integer`: the table number, from 1 to 999;
- `neighbor`, a `string`: the name of the guest who will sit next to them;
- `direction`, a `string`: where to find the table;
- `distance`, a `double`: the distance to the table in meters.

It returns three sentences, shown here on three lines, which the function joins into one line, with a single space between them:

```text
Welcome to my party, <name>!
You have been assigned to table <table>. Your table is <direction>, exactly <distance> meters from here.
You will be sitting next to <neighbor>.
```

The first sentence is the welcome message from task 1.
The table number always has 3 digits: a table number with fewer digits gets zeros at the start, so table 3 is `003`.
The distance is rounded to 1 digit after the decimal point.

```pascal
AssignTable('Christiane', 27, 'Frank', 'on the left', 23.7834298)
// => 'Welcome to my party, Christiane! You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here. You will be sitting next to Frank.'
```

## 4. Write a line of the seating plan

The robot also prints a seating plan, with one line for each guest.
Each line is exactly 20 characters long: the guest's name, then dots, then the table number with 3 digits, as in task 3.

Implement the `SeatingPlanLine` function.
It takes the guest's `name`, a `string` of 1 to 16 characters, and their `table`, an `integer` from 1 to 999, and returns the line:

```pascal
SeatingPlanLine('Christiane', 27)
// => 'Christiane.......027'
SeatingPlanLine('Al', 3)
// => 'Al...............003'
```
