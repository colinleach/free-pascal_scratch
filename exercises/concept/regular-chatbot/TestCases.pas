unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  RegularChatbotTest = class(TTestCase)
  published
    // Task 1: Check a valid command
    procedure command_starts_with_chatbot;
    procedure chatbot_not_at_the_start;
    procedure command_in_upper_case;
    procedure command_in_lower_case;
    procedure chatbot_with_no_comma;
    procedure chatbot_split_in_two;
    procedure chatbots_is_another_word;
    procedure empty_command;
    // Task 2: Remove encrypted emojis
    procedure one_emoji;
    procedure two_emojis;
    procedure emoji_with_one_digit;
    procedure no_emojis;
    procedure the_word_emoji_alone_stays;
    // Task 3: Check a valid phone number
    procedure valid_spanish_number;
    procedure valid_german_number;
    procedure number_without_country_code;
    procedure digits_in_the_wrong_groups;
    procedure country_code_without_plus;
    procedure one_digit_too_many;
    procedure text_before_the_number;
    // Task 4: Get website links
    procedure one_link;
    procedure two_links;
    procedure link_with_several_dots;
    procedure link_at_the_end_of_a_sentence;
    procedure three_links;
    procedure no_links;
    // Task 5: Greet the user
    procedure greet_pablo_sanz;
    procedure greet_sandro_stephan;
    procedure greet_john_smith;
  end;

implementation

uses RegularChatbot;

// Task 1: Check a valid command

procedure RegularChatbotTest.command_starts_with_chatbot;
begin
  TapAssertTrue(Self, 'command starts with Chatbot', true, RegularChatbot.IsValidCommand('Chatbot, Do you understand this command?'));
end;

procedure RegularChatbotTest.chatbot_not_at_the_start;
begin
  TapAssertTrue(Self, 'Chatbot not at the start', false, RegularChatbot.IsValidCommand('Hey Chatbot, please tell me what is the weather for tomorrow.'));
end;

procedure RegularChatbotTest.command_in_upper_case;
begin
  TapAssertTrue(Self, 'command in upper case', true, RegularChatbot.IsValidCommand('CHATBOT, Is it okay if I shout at you?'));
end;

procedure RegularChatbotTest.command_in_lower_case;
begin
  TapAssertTrue(Self, 'command in lower case', true, RegularChatbot.IsValidCommand('chatbot, please tell me what is happening here.'));
end;

procedure RegularChatbotTest.chatbot_with_no_comma;
begin
  TapAssertTrue(Self, 'Chatbot with no comma', true, RegularChatbot.IsValidCommand('Chatbot play some music'));
end;

procedure RegularChatbotTest.chatbot_split_in_two;
begin
  TapAssertTrue(Self, 'chat bot split in two', false, RegularChatbot.IsValidCommand('Chat bot, are you there?'));
end;

procedure RegularChatbotTest.chatbots_is_another_word;
begin
  TapAssertTrue(Self, 'Chatbots is another word', false, RegularChatbot.IsValidCommand('Chatbots are great'));
end;

procedure RegularChatbotTest.empty_command;
begin
  TapAssertTrue(Self, 'empty command', false, RegularChatbot.IsValidCommand(''));
end;

// Task 2: Remove encrypted emojis

procedure RegularChatbotTest.one_emoji;
begin
  TapAssertTrue(Self, 'one emoji', 'What was your name?  Sorry I forgot about it.', RegularChatbot.RemoveEmoji('What was your name? emoji2134 Sorry I forgot about it.'));
end;

procedure RegularChatbotTest.two_emojis;
begin
  TapAssertTrue(Self, 'two emojis', ' How about ordering  ?', RegularChatbot.RemoveEmoji('emoji5321 How about ordering emoji8921 ?'));
end;

procedure RegularChatbotTest.emoji_with_one_digit;
begin
  TapAssertTrue(Self, 'emoji with one digit', 'Good morning !', RegularChatbot.RemoveEmoji('Good morning emoji7!'));
end;

procedure RegularChatbotTest.no_emojis;
begin
  TapAssertTrue(Self, 'no emojis', 'Nothing to remove here.', RegularChatbot.RemoveEmoji('Nothing to remove here.'));
end;

procedure RegularChatbotTest.the_word_emoji_alone_stays;
begin
  TapAssertTrue(Self, 'the word emoji alone stays', 'Do you like emoji art?', RegularChatbot.RemoveEmoji('Do you like emoji art?'));
end;

// Task 3: Check a valid phone number

procedure RegularChatbotTest.valid_spanish_number;
begin
  TapAssertTrue(Self, 'valid Spanish number', 'Thanks! You can now download me to your phone.', RegularChatbot.CheckPhoneNumber('(+34) 643-876-459'));
end;

procedure RegularChatbotTest.valid_german_number;
begin
  TapAssertTrue(Self, 'valid German number', 'Thanks! You can now download me to your phone.', RegularChatbot.CheckPhoneNumber('(+49) 543-928-190'));
end;

procedure RegularChatbotTest.number_without_country_code;
begin
  TapAssertTrue(Self, 'number without country code', 'Oops, it seems like I cannot reach out to 322-787-654', RegularChatbot.CheckPhoneNumber('322-787-654'));
end;

procedure RegularChatbotTest.digits_in_the_wrong_groups;
begin
  TapAssertTrue(Self, 'digits in the wrong groups', 'Oops, it seems like I cannot reach out to 4355-67-274', RegularChatbot.CheckPhoneNumber('4355-67-274'));
end;

procedure RegularChatbotTest.country_code_without_plus;
begin
  TapAssertTrue(Self, 'country code without plus', 'Oops, it seems like I cannot reach out to (34) 643-876-459', RegularChatbot.CheckPhoneNumber('(34) 643-876-459'));
end;

procedure RegularChatbotTest.one_digit_too_many;
begin
  TapAssertTrue(Self, 'one digit too many', 'Oops, it seems like I cannot reach out to (+34) 643-876-4591', RegularChatbot.CheckPhoneNumber('(+34) 643-876-4591'));
end;

procedure RegularChatbotTest.text_before_the_number;
begin
  TapAssertTrue(Self, 'text before the number', 'Oops, it seems like I cannot reach out to call (+34) 643-876-459', RegularChatbot.CheckPhoneNumber('call (+34) 643-876-459'));
end;

// Task 4: Get website links

procedure RegularChatbotTest.one_link;
begin
  TapAssertTrue(Self, 'one link', 'youtube.com', RegularChatbot.GetLinks('You can check more info on youtube.com'));
end;

procedure RegularChatbotTest.two_links;
begin
  TapAssertTrue(Self, 'two links', 'reddit.com, notion.so', RegularChatbot.GetLinks('That was from reddit.com and notion.so'));
end;

procedure RegularChatbotTest.link_with_several_dots;
begin
  TapAssertTrue(Self, 'link with several dots', 'www.exercism.org', RegularChatbot.GetLinks('I learned a lot from www.exercism.org'));
end;

procedure RegularChatbotTest.link_at_the_end_of_a_sentence;
begin
  TapAssertTrue(Self, 'link at the end of a sentence', 'wikipedia.org', RegularChatbot.GetLinks('Look it up on wikipedia.org.'));
end;

procedure RegularChatbotTest.three_links;
begin
  TapAssertTrue(Self, 'three links', 'a.com, b.org, c.net', RegularChatbot.GetLinks('Try a.com, b.org or c.net'));
end;

procedure RegularChatbotTest.no_links;
begin
  TapAssertTrue(Self, 'no links', '', RegularChatbot.GetLinks('I do not know any good websites.'));
end;

// Task 5: Greet the user

procedure RegularChatbotTest.greet_pablo_sanz;
begin
  TapAssertTrue(Self, 'greet Pablo Sanz', 'Nice to meet you, Pablo Sanz', RegularChatbot.NiceToMeetYou('Sanz, Pablo'));
end;

procedure RegularChatbotTest.greet_sandro_stephan;
begin
  TapAssertTrue(Self, 'greet Sandro Stephan', 'Nice to meet you, Sandro Stephan', RegularChatbot.NiceToMeetYou('Stephan, Sandro'));
end;

procedure RegularChatbotTest.greet_john_smith;
begin
  TapAssertTrue(Self, 'greet John Smith', 'Nice to meet you, John Smith', RegularChatbot.NiceToMeetYou('Smith, John'));
end;

initialization
RegisterTest(RegularChatbotTest);

end.
