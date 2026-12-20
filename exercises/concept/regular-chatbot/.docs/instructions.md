# Instructions

You have been hired as a Regular Expression Specialist in a company that is developing a chatbot.

It is at an early stage of development, so your mission is to use regular expressions to help the chatbot understand what its users write.

~~~~exercism/note
For learning purposes, please solve these tasks with regular expressions, from the `RegExpr` unit.
Other ways are sometimes possible, and may even be faster.
~~~~

## 1. Check a valid command

To give the chatbot a command, the user must write the word `Chatbot` at the start of the message.
The word can be in upper or lower case, or a mixture, but it must be the whole word: `Chatbots` is a different word.

Write the function `IsValidCommand`, which takes a message, a `string`, and returns `true` if it is a valid command.

```pascal
IsValidCommand('Chatbot, play a song from the 80s.')                  // => true
IsValidCommand('Hey Chatbot, where is the closest pharmacy?')         // => false
IsValidCommand('CHATBOT, do you have a solution for this challenge?') // => true
IsValidCommand('Chatbots are great')                                  // => false
```

## 2. Remove encrypted emojis

The chatbot has a hard time understanding emojis.
In the messages it receives, each emoji is written as `emoji` followed by its id, a number.

Write the function `RemoveEmoji`, which takes a message, a `string`, and returns it with every emoji removed.
Remove only the emojis, and leave the spaces around them as they are.

```pascal
RemoveEmoji('I love playing videogames emoji3465 it is one of my hobbies')
// => 'I love playing videogames  it is one of my hobbies'
```

## 3. Check a valid phone number

The chatbot can be downloaded to a phone, so it asks the user for a phone number.
It can only read numbers in this format, where each `#` is a digit:

```text
(+##) ###-###-###
```

Write the function `CheckPhoneNumber`, which takes a phone number, a `string`.
If the whole string has the format, it returns `'Thanks! You can now download me to your phone.'`.
Otherwise it returns `'Oops, it seems like I cannot reach out to '`, followed by the number.

```pascal
CheckPhoneNumber('(+34) 659-771-594') // => 'Thanks! You can now download me to your phone.'
CheckPhoneNumber('659-771-594')       // => 'Oops, it seems like I cannot reach out to 659-771-594'
```

## 4. Get website links

The chatbot is curious, and likes to ask users about websites where it can learn more.

Write the function `GetLinks`, which takes a message, a `string`, and returns the links to websites in it, in the order they appear, separated by a comma and a space.
A link is two or more words of letters, digits or `_`, joined by full stops, such as `exercism.org` or `www.exercism.org`.
If there are no links, it returns an empty string.

```pascal
GetLinks('I learned a lot from exercism.org') // => 'exercism.org'
GetLinks('Try reddit.com and notion.so')      // => 'reddit.com, notion.so'
```

## 5. Greet the user

The chatbot gets each user's full name from their profile, written as surname, comma, space, first name: `Smith, John`.
It wants to make a good impression, and greet the user politely.

Write the function `NiceToMeetYou`, which takes a full name, a `string`, and returns a greeting with the first name before the surname.

```pascal
NiceToMeetYou('Smith, John') // => 'Nice to meet you, John Smith'
```
