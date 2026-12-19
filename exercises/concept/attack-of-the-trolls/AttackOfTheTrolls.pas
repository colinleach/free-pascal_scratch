unit AttackOfTheTrolls;

{$mode ObjFPC}{$H+}

interface

type
  TAccountType = (atGuest, atUser, atModerator);
  TPermission = (pmRead, pmWrite, pmDelete);
  TPermissions = set of TPermission;

function DefaultPermissions(const accountType : TAccountType) : TPermissions;
function Grant(const current : TPermissions; const permissions : TPermissions) : TPermissions;
function Revoke(const current : TPermissions; const permissions : TPermissions) : TPermissions;
function Check(const current : TPermissions; const permission : TPermission) : boolean;
function HasDefaultPermissions(const accountType : TAccountType; const current : TPermissions) : boolean;

implementation

uses SysUtils;

function DefaultPermissions(const accountType : TAccountType) : TPermissions;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [TPermission(Ord(accountType))];
end;

function Grant(const current : TPermissions; const permissions : TPermissions) : TPermissions;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := current * permissions;
end;

function Revoke(const current : TPermissions; const permissions : TPermissions) : TPermissions;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := current * permissions;
end;

function Check(const current : TPermissions; const permission : TPermission) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := (current = []) and (permission = pmRead);
end;

function HasDefaultPermissions(const accountType : TAccountType; const current : TPermissions) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := (current = []) and (accountType = atGuest);
end;

end.
