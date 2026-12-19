unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  AttackOfTheTrollsTest = class(TTestCase)
  published
    // Task 1: Get the default permissions for an account type
    procedure default_for_a_guest;
    procedure default_for_a_user;
    procedure default_for_a_moderator;
    // Task 2: Grant permissions
    procedure grant_read_to_none;
    procedure grant_read_to_read;
    procedure grant_all_to_none;
    procedure grant_delete_to_read_and_write;
    procedure grant_read_and_write_to_none;
    procedure grant_none_to_write;
    // Task 3: Revoke permissions
    procedure revoke_none_from_read;
    procedure revoke_write_from_write;
    procedure revoke_delete_from_all;
    procedure revoke_read_and_write_from_read;
    procedure revoke_all_from_read_and_write;
    procedure revoke_delete_from_read;
    // Task 4: Check for a permission
    procedure check_read_on_none;
    procedure check_write_on_read;
    procedure check_read_on_read;
    procedure check_delete_on_all;
    procedure check_write_on_read_and_write;
    procedure check_delete_on_read_and_write;
    // Task 5: Check for the default permissions
    procedure guest_with_read_has_the_defaults;
    procedure guest_with_read_and_write_is_not_default;
    procedure user_with_read_and_write_has_the_defaults;
    procedure user_with_only_read_is_not_default;
    procedure user_with_read_and_delete_is_not_default;
    procedure moderator_with_all_has_the_defaults;
    procedure moderator_with_none_is_not_default;
  end;

implementation

uses AttackOfTheTrolls;

// TapAssertTrue cannot compare a TPermissions set, so the tests compare it as text, such as '[pmRead, pmWrite]'.
function PermissionsText(const permissions : TPermissions) : string;
var
  permission : TPermission;
  name : string;
begin
  result := '';
  for permission in permissions do
  begin
    if result <> '' then
      result := result + ', ';
    WriteStr(name, permission);
    result := result + name;
  end;
  result := '[' + result + ']';
end;

// Task 1: Get the default permissions for an account type

procedure AttackOfTheTrollsTest.default_for_a_guest;
begin
  TapAssertTrue(Self, 'default for a guest', '[pmRead]', PermissionsText(AttackOfTheTrolls.DefaultPermissions(atGuest)));
end;

procedure AttackOfTheTrollsTest.default_for_a_user;
begin
  TapAssertTrue(Self, 'default for a user', '[pmRead, pmWrite]', PermissionsText(AttackOfTheTrolls.DefaultPermissions(atUser)));
end;

procedure AttackOfTheTrollsTest.default_for_a_moderator;
begin
  TapAssertTrue(Self, 'default for a moderator', '[pmRead, pmWrite, pmDelete]', PermissionsText(AttackOfTheTrolls.DefaultPermissions(atModerator)));
end;

// Task 2: Grant permissions

procedure AttackOfTheTrollsTest.grant_read_to_none;
begin
  TapAssertTrue(Self, 'grant read to none', '[pmRead]', PermissionsText(AttackOfTheTrolls.Grant([], [pmRead])));
end;

procedure AttackOfTheTrollsTest.grant_read_to_read;
begin
  TapAssertTrue(Self, 'grant read to read', '[pmRead]', PermissionsText(AttackOfTheTrolls.Grant([pmRead], [pmRead])));
end;

procedure AttackOfTheTrollsTest.grant_all_to_none;
begin
  TapAssertTrue(Self, 'grant all to none', '[pmRead, pmWrite, pmDelete]', PermissionsText(AttackOfTheTrolls.Grant([], [pmRead, pmWrite, pmDelete])));
end;

procedure AttackOfTheTrollsTest.grant_delete_to_read_and_write;
begin
  TapAssertTrue(Self, 'grant delete to read and write', '[pmRead, pmWrite, pmDelete]', PermissionsText(AttackOfTheTrolls.Grant([pmRead, pmWrite], [pmDelete])));
end;

procedure AttackOfTheTrollsTest.grant_read_and_write_to_none;
begin
  TapAssertTrue(Self, 'grant read and write to none', '[pmRead, pmWrite]', PermissionsText(AttackOfTheTrolls.Grant([], [pmRead, pmWrite])));
end;

procedure AttackOfTheTrollsTest.grant_none_to_write;
begin
  TapAssertTrue(Self, 'grant none to write', '[pmWrite]', PermissionsText(AttackOfTheTrolls.Grant([pmWrite], [])));
end;

// Task 3: Revoke permissions

procedure AttackOfTheTrollsTest.revoke_none_from_read;
begin
  TapAssertTrue(Self, 'revoke none from read', '[pmRead]', PermissionsText(AttackOfTheTrolls.Revoke([pmRead], [])));
end;

procedure AttackOfTheTrollsTest.revoke_write_from_write;
begin
  TapAssertTrue(Self, 'revoke write from write', '[]', PermissionsText(AttackOfTheTrolls.Revoke([pmWrite], [pmWrite])));
end;

procedure AttackOfTheTrollsTest.revoke_delete_from_all;
begin
  TapAssertTrue(Self, 'revoke delete from all', '[pmRead, pmWrite]', PermissionsText(AttackOfTheTrolls.Revoke([pmRead, pmWrite, pmDelete], [pmDelete])));
end;

procedure AttackOfTheTrollsTest.revoke_read_and_write_from_read;
begin
  TapAssertTrue(Self, 'revoke read and write from read', '[]', PermissionsText(AttackOfTheTrolls.Revoke([pmRead], [pmRead, pmWrite])));
end;

procedure AttackOfTheTrollsTest.revoke_all_from_read_and_write;
begin
  TapAssertTrue(Self, 'revoke all from read and write', '[]', PermissionsText(AttackOfTheTrolls.Revoke([pmRead, pmWrite], [pmRead, pmWrite, pmDelete])));
end;

procedure AttackOfTheTrollsTest.revoke_delete_from_read;
begin
  TapAssertTrue(Self, 'revoke delete from read', '[pmRead]', PermissionsText(AttackOfTheTrolls.Revoke([pmRead], [pmDelete])));
end;

// Task 4: Check for a permission

procedure AttackOfTheTrollsTest.check_read_on_none;
begin
  TapAssertTrue(Self, 'check read on none', false, AttackOfTheTrolls.Check([], pmRead));
end;

procedure AttackOfTheTrollsTest.check_write_on_read;
begin
  TapAssertTrue(Self, 'check write on read', false, AttackOfTheTrolls.Check([pmRead], pmWrite));
end;

procedure AttackOfTheTrollsTest.check_read_on_read;
begin
  TapAssertTrue(Self, 'check read on read', true, AttackOfTheTrolls.Check([pmRead], pmRead));
end;

procedure AttackOfTheTrollsTest.check_delete_on_all;
begin
  TapAssertTrue(Self, 'check delete on all', true, AttackOfTheTrolls.Check([pmRead, pmWrite, pmDelete], pmDelete));
end;

procedure AttackOfTheTrollsTest.check_write_on_read_and_write;
begin
  TapAssertTrue(Self, 'check write on read and write', true, AttackOfTheTrolls.Check([pmRead, pmWrite], pmWrite));
end;

procedure AttackOfTheTrollsTest.check_delete_on_read_and_write;
begin
  TapAssertTrue(Self, 'check delete on read and write', false, AttackOfTheTrolls.Check([pmRead, pmWrite], pmDelete));
end;

// Task 5: Check for the default permissions

procedure AttackOfTheTrollsTest.guest_with_read_has_the_defaults;
begin
  TapAssertTrue(Self, 'guest with read has the defaults', true, AttackOfTheTrolls.HasDefaultPermissions(atGuest, [pmRead]));
end;

procedure AttackOfTheTrollsTest.guest_with_read_and_write_is_not_default;
begin
  TapAssertTrue(Self, 'guest with read and write is not the default', false, AttackOfTheTrolls.HasDefaultPermissions(atGuest, [pmRead, pmWrite]));
end;

procedure AttackOfTheTrollsTest.user_with_read_and_write_has_the_defaults;
begin
  TapAssertTrue(Self, 'user with read and write has the defaults', true, AttackOfTheTrolls.HasDefaultPermissions(atUser, [pmRead, pmWrite]));
end;

procedure AttackOfTheTrollsTest.user_with_only_read_is_not_default;
begin
  TapAssertTrue(Self, 'user with only read is not the default', false, AttackOfTheTrolls.HasDefaultPermissions(atUser, [pmRead]));
end;

procedure AttackOfTheTrollsTest.user_with_read_and_delete_is_not_default;
begin
  TapAssertTrue(Self, 'user with read and delete is not the default', false, AttackOfTheTrolls.HasDefaultPermissions(atUser, [pmRead, pmDelete]));
end;

procedure AttackOfTheTrollsTest.moderator_with_all_has_the_defaults;
begin
  TapAssertTrue(Self, 'moderator with all has the defaults', true, AttackOfTheTrolls.HasDefaultPermissions(atModerator, [pmRead, pmWrite, pmDelete]));
end;

procedure AttackOfTheTrollsTest.moderator_with_none_is_not_default;
begin
  TapAssertTrue(Self, 'moderator with none is not the default', false, AttackOfTheTrolls.HasDefaultPermissions(atModerator, []));
end;

initialization
RegisterTest(AttackOfTheTrollsTest);

end.
