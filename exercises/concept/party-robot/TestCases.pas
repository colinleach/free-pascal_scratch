unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  PartyRobotTest = class(TTestCase)
  published
    // Task 1: Welcome a new guest to the party
    procedure welcome_christiane;
    procedure welcome_chihiro;
    procedure welcome_xuan_jing;
    // Task 2: Welcome a new guest whose birthday is today
    procedure happy_birthday_frank;
    procedure happy_birthday_chihiro;
    procedure happy_birthday_xuan_jing;
    procedure happy_birthday_to_a_young_guest;
    // Task 3: Give directions
    procedure directions_for_christiane;
    procedure directions_for_chihiro;
    procedure directions_for_xuan_jing;
    procedure directions_for_paula;
    procedure directions_when_rounding_carries_into_a_new_digit;
    // Task 4: Write a line of the seating plan
    procedure seating_plan_line_for_christiane;
    procedure seating_plan_line_for_a_short_name;
    procedure seating_plan_line_for_a_long_name;
    procedure seating_plan_line_for_a_name_with_a_space;
    procedure seating_plan_line_for_a_one_letter_name;
  end;

implementation

uses PartyRobot;

// Task 1: Welcome a new guest to the party

procedure PartyRobotTest.welcome_christiane;
begin
  TapAssertTrue(Self, 'welcome Christiane',
    'Welcome to my party, Christiane!',
    PartyRobot.Welcome('Christiane'));
end;

procedure PartyRobotTest.welcome_chihiro;
begin
  TapAssertTrue(Self, 'welcome Chihiro',
    'Welcome to my party, Chihiro!',
    PartyRobot.Welcome('Chihiro'));
end;

procedure PartyRobotTest.welcome_xuan_jing;
begin
  TapAssertTrue(Self, 'welcome Xuan Jing',
    'Welcome to my party, Xuan Jing!',
    PartyRobot.Welcome('Xuan Jing'));
end;

// Task 2: Welcome a new guest whose birthday is today

procedure PartyRobotTest.happy_birthday_frank;
begin
  TapAssertTrue(Self, 'happy birthday Frank',
    'Happy birthday Frank! You are now 58 years old!',
    PartyRobot.HappyBirthday('Frank', 58));
end;

procedure PartyRobotTest.happy_birthday_chihiro;
begin
  TapAssertTrue(Self, 'happy birthday Chihiro',
    'Happy birthday Chihiro! You are now 61 years old!',
    PartyRobot.HappyBirthday('Chihiro', 61));
end;

procedure PartyRobotTest.happy_birthday_xuan_jing;
begin
  TapAssertTrue(Self, 'happy birthday Xuan Jing',
    'Happy birthday Xuan Jing! You are now 17 years old!',
    PartyRobot.HappyBirthday('Xuan Jing', 17));
end;

procedure PartyRobotTest.happy_birthday_to_a_young_guest;
begin
  TapAssertTrue(Self, 'happy birthday to a young guest',
    'Happy birthday Lena! You are now 5 years old!',
    PartyRobot.HappyBirthday('Lena', 5));
end;

// Task 3: Give directions

procedure PartyRobotTest.directions_for_christiane;
begin
  TapAssertTrue(Self, 'directions for Christiane',
    'Welcome to my party, Christiane! You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here. You will be sitting next to Frank.',
    PartyRobot.AssignTable('Christiane', 27, 'Frank', 'on the left', 23.7834298));
end;

procedure PartyRobotTest.directions_for_chihiro;
begin
  TapAssertTrue(Self, 'directions for Chihiro',
    'Welcome to my party, Chihiro! You have been assigned to table 022. Your table is straight ahead, exactly 9.2 meters from here. You will be sitting next to Akachi Chikondi.',
    PartyRobot.AssignTable('Chihiro', 22, 'Akachi Chikondi', 'straight ahead', 9.2394381));
end;

procedure PartyRobotTest.directions_for_xuan_jing;
begin
  TapAssertTrue(Self, 'directions for Xuan Jing',
    'Welcome to my party, Xuan Jing! You have been assigned to table 004. Your table is by the window, exactly 23.5 meters from here. You will be sitting next to Renee.',
    PartyRobot.AssignTable('Xuan Jing', 4, 'Renee', 'by the window', 23.470103));
end;

procedure PartyRobotTest.directions_for_paula;
begin
  TapAssertTrue(Self, 'directions for Paula',
    'Welcome to my party, Paula! You have been assigned to table 101. Your table is on the right, exactly 100.0 meters from here. You will be sitting next to Chioma.',
    PartyRobot.AssignTable('Paula', 101, 'Chioma', 'on the right', 100.0));
end;

procedure PartyRobotTest.directions_when_rounding_carries_into_a_new_digit;
begin
  TapAssertTrue(Self, 'directions when rounding carries into a new digit',
    'Welcome to my party, Ahmed! You have been assigned to table 003. Your table is near the door, exactly 10.0 meters from here. You will be sitting next to Sofia.',
    PartyRobot.AssignTable('Ahmed', 3, 'Sofia', 'near the door', 9.96));
end;

// Task 4: Write a line of the seating plan

procedure PartyRobotTest.seating_plan_line_for_christiane;
begin
  TapAssertTrue(Self, 'seating plan line for Christiane',
    'Christiane.......027',
    PartyRobot.SeatingPlanLine('Christiane', 27));
end;

procedure PartyRobotTest.seating_plan_line_for_a_short_name;
begin
  TapAssertTrue(Self, 'seating plan line for a short name',
    'Al...............003',
    PartyRobot.SeatingPlanLine('Al', 3));
end;

procedure PartyRobotTest.seating_plan_line_for_a_long_name;
begin
  TapAssertTrue(Self, 'seating plan line for a long name',
    'Maximiliana Rose.101',
    PartyRobot.SeatingPlanLine('Maximiliana Rose', 101));
end;

procedure PartyRobotTest.seating_plan_line_for_a_name_with_a_space;
begin
  TapAssertTrue(Self, 'seating plan line for a name with a space',
    'Akachi Chikondi..022',
    PartyRobot.SeatingPlanLine('Akachi Chikondi', 22));
end;

procedure PartyRobotTest.seating_plan_line_for_a_one_letter_name;
begin
  TapAssertTrue(Self, 'seating plan line for a one-letter name',
    'Q................999',
    PartyRobot.SeatingPlanLine('Q', 999));
end;

initialization
RegisterTest(PartyRobotTest);

end.
