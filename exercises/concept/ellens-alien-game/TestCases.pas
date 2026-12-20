unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  EllensAlienGameTest = class(TTestCase)
  published
    // Task 1: Create an alien
    procedure new_alien_has_its_x_coordinate;
    procedure new_alien_has_its_y_coordinate;
    procedure new_alien_has_health_3;
    procedure new_alien_with_a_negative_y_coordinate;
    procedure each_alien_has_its_own_coordinates;
    // Task 2: Hit an alien
    procedure hit_once;
    procedure hit_three_times;
    procedure health_never_drops_below_0;
    procedure hit_changes_only_the_alien_hit;
    // Task 3: Check if an alien is alive
    procedure new_alien_is_alive;
    procedure alien_is_alive_after_two_hits;
    procedure alien_is_dead_after_three_hits;
    procedure alien_stays_dead_after_more_hits;
    // Task 4: Teleport an alien
    procedure teleport_changes_x;
    procedure teleport_changes_y;
    procedure teleport_keeps_the_health;
    // Task 5: Detect a collision
    procedure no_collision_at_different_coordinates;
    procedure collision_after_a_teleport;
    procedure no_collision_with_only_the_same_x;
    procedure no_collision_with_only_the_same_y;
    procedure an_alien_collides_with_itself;
    // Task 6: Move a fleet
    procedure move_by_changes_x;
    procedure move_by_changes_y;
    procedure move_by_twice;
    procedure move_fleet_moves_the_first_alien;
    procedure move_fleet_moves_the_second_alien;
    procedure move_fleet_of_one_alien;
  end;

implementation

uses EllensAlienGame;

// Task 1: Create an alien

procedure EllensAlienGameTest.new_alien_has_its_x_coordinate;
var
  alien : TAlien;
begin
  alien := TAlien.Create(2, 5);
  try
    TapAssertTrue(Self, 'new alien has its x coordinate', 2, alien.GetX);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.new_alien_has_its_y_coordinate;
var
  alien : TAlien;
begin
  alien := TAlien.Create(2, 5);
  try
    TapAssertTrue(Self, 'new alien has its y coordinate', 5, alien.GetY);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.new_alien_has_health_3;
var
  alien : TAlien;
begin
  alien := TAlien.Create(2, 5);
  try
    TapAssertTrue(Self, 'new alien has health 3', 3, alien.GetHealth);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.new_alien_with_a_negative_y_coordinate;
var
  alien : TAlien;
begin
  alien := TAlien.Create(-1, -7);
  try
    TapAssertTrue(Self, 'new alien with a negative y coordinate', -7, alien.GetY);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.each_alien_has_its_own_coordinates;
var
  first, second : TAlien;
begin
  first := TAlien.Create(1, 2);
  second := TAlien.Create(3, 4);
  try
    TapAssertTrue(Self, 'each alien has its own coordinates', 1, first.GetX);
  finally
    first.Free;
    second.Free;
  end;
end;

// Task 2: Hit an alien

procedure EllensAlienGameTest.hit_once;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    TapAssertTrue(Self, 'hit once', 2, alien.GetHealth);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.hit_three_times;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    alien.Hit;
    alien.Hit;
    TapAssertTrue(Self, 'hit three times', 0, alien.GetHealth);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.health_never_drops_below_0;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    alien.Hit;
    alien.Hit;
    alien.Hit;
    TapAssertTrue(Self, 'health never drops below 0', 0, alien.GetHealth);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.hit_changes_only_the_alien_hit;
var
  first, second : TAlien;
begin
  first := TAlien.Create(0, 0);
  second := TAlien.Create(1, 1);
  try
    first.Hit;
    TapAssertTrue(Self, 'hit changes only the alien hit', 3, second.GetHealth);
  finally
    first.Free;
    second.Free;
  end;
end;

// Task 3: Check if an alien is alive

procedure EllensAlienGameTest.new_alien_is_alive;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    TapAssertTrue(Self, 'new alien is alive', true, alien.IsAlive);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.alien_is_alive_after_two_hits;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    alien.Hit;
    TapAssertTrue(Self, 'alien is alive after two hits', true, alien.IsAlive);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.alien_is_dead_after_three_hits;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    alien.Hit;
    alien.Hit;
    TapAssertTrue(Self, 'alien is dead after three hits', false, alien.IsAlive);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.alien_stays_dead_after_more_hits;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    alien.Hit;
    alien.Hit;
    alien.Hit;
    TapAssertTrue(Self, 'alien stays dead after more hits', false, alien.IsAlive);
  finally
    alien.Free;
  end;
end;

// Task 4: Teleport an alien

procedure EllensAlienGameTest.teleport_changes_x;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Teleport(5, -4);
    TapAssertTrue(Self, 'teleport changes x', 5, alien.GetX);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.teleport_changes_y;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Teleport(5, -4);
    TapAssertTrue(Self, 'teleport changes y', -4, alien.GetY);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.teleport_keeps_the_health;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.Hit;
    alien.Teleport(5, -4);
    TapAssertTrue(Self, 'teleport keeps the health', 2, alien.GetHealth);
  finally
    alien.Free;
  end;
end;

// Task 5: Detect a collision

procedure EllensAlienGameTest.no_collision_at_different_coordinates;
var
  lrrr, ndnd : TAlien;
begin
  lrrr := TAlien.Create(3, 6);
  ndnd := TAlien.Create(-2, 12);
  try
    TapAssertTrue(Self, 'no collision at different coordinates', false, lrrr.CollisionDetection(ndnd));
  finally
    lrrr.Free;
    ndnd.Free;
  end;
end;

procedure EllensAlienGameTest.collision_after_a_teleport;
var
  lrrr, ndnd : TAlien;
begin
  lrrr := TAlien.Create(3, 6);
  ndnd := TAlien.Create(-2, 12);
  try
    ndnd.Teleport(3, 6);
    TapAssertTrue(Self, 'collision after a teleport', true, ndnd.CollisionDetection(lrrr));
  finally
    lrrr.Free;
    ndnd.Free;
  end;
end;

procedure EllensAlienGameTest.no_collision_with_only_the_same_x;
var
  lrrr, ndnd : TAlien;
begin
  lrrr := TAlien.Create(3, 6);
  ndnd := TAlien.Create(3, 7);
  try
    TapAssertTrue(Self, 'no collision with only the same x', false, lrrr.CollisionDetection(ndnd));
  finally
    lrrr.Free;
    ndnd.Free;
  end;
end;

procedure EllensAlienGameTest.no_collision_with_only_the_same_y;
var
  lrrr, ndnd : TAlien;
begin
  lrrr := TAlien.Create(3, 6);
  ndnd := TAlien.Create(4, 6);
  try
    TapAssertTrue(Self, 'no collision with only the same y', false, lrrr.CollisionDetection(ndnd));
  finally
    lrrr.Free;
    ndnd.Free;
  end;
end;

procedure EllensAlienGameTest.an_alien_collides_with_itself;
var
  alien : TAlien;
begin
  alien := TAlien.Create(3, 6);
  try
    TapAssertTrue(Self, 'an alien collides with itself', true, alien.CollisionDetection(alien));
  finally
    alien.Free;
  end;
end;

// Task 6: Move a fleet

procedure EllensAlienGameTest.move_by_changes_x;
var
  alien : TAlien;
begin
  alien := TAlien.Create(1, 1);
  try
    alien.MoveBy(2, -3);
    TapAssertTrue(Self, 'move by changes x', 3, alien.GetX);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.move_by_changes_y;
var
  alien : TAlien;
begin
  alien := TAlien.Create(1, 1);
  try
    alien.MoveBy(2, -3);
    TapAssertTrue(Self, 'move by changes y', -2, alien.GetY);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.move_by_twice;
var
  alien : TAlien;
begin
  alien := TAlien.Create(0, 0);
  try
    alien.MoveBy(2, 2);
    alien.MoveBy(3, -1);
    TapAssertTrue(Self, 'move by twice', 5, alien.GetX);
  finally
    alien.Free;
  end;
end;

procedure EllensAlienGameTest.move_fleet_moves_the_first_alien;
var
  first, second : TAlien;
begin
  first := TAlien.Create(0, 0);
  second := TAlien.Create(4, 7);
  try
    EllensAlienGame.MoveFleet([first, second], 2, -3);
    TapAssertTrue(Self, 'move fleet moves the first alien', 2, first.GetX);
  finally
    first.Free;
    second.Free;
  end;
end;

procedure EllensAlienGameTest.move_fleet_moves_the_second_alien;
var
  first, second : TAlien;
begin
  first := TAlien.Create(0, 0);
  second := TAlien.Create(4, 7);
  try
    EllensAlienGame.MoveFleet([first, second], 2, -3);
    TapAssertTrue(Self, 'move fleet moves the second alien', 4, second.GetY);
  finally
    first.Free;
    second.Free;
  end;
end;

procedure EllensAlienGameTest.move_fleet_of_one_alien;
var
  alien : TAlien;
begin
  alien := TAlien.Create(5, 5);
  try
    EllensAlienGame.MoveFleet([alien], -5, 0);
    TapAssertTrue(Self, 'move fleet of one alien', 0, alien.GetX);
  finally
    alien.Free;
  end;
end;

initialization
RegisterTest(EllensAlienGameTest);

end.
