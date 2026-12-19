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

function DefaultPermissions(const accountType : TAccountType) : TPermissions;
begin
  case accountType of
    atGuest: result := [pmRead];
    atUser: result := [pmRead, pmWrite];
    atModerator: result := [pmRead..pmDelete];
  end;
end;

function Grant(const current : TPermissions; const permissions : TPermissions) : TPermissions;
begin
  result := current + permissions;
end;

function Revoke(const current : TPermissions; const permissions : TPermissions) : TPermissions;
begin
  result := current - permissions;
end;

function Check(const current : TPermissions; const permission : TPermission) : boolean;
begin
  result := permission in current;
end;

function HasDefaultPermissions(const accountType : TAccountType; const current : TPermissions) : boolean;
begin
  result := current = DefaultPermissions(accountType);
end;

end.
