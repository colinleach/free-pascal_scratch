# Instructions

In this exercise, you will be checking the permissions of user accounts on an internet forum.
The forum has three permissions:

- read posts;
- write posts;
- delete posts.

There are three types of account, each with its own default permissions:

- guests can read posts;
- users can read and write posts;
- moderators can read, write and delete posts: they have every permission.

An account's permissions can be changed: a guest can be given permission to write posts, for example, or an account can have every permission taken away, leaving it with none.

The file `AttackOfTheTrolls.pas` already declares the types you will need:

```pascal
type
  TAccountType = (atGuest, atUser, atModerator);
  TPermission = (pmRead, pmWrite, pmDelete);
  TPermissions = set of TPermission;
```

An account's permissions are a `TPermissions` set, which holds each permission the account has.

You have five tasks.

## 1. Get the default permissions for an account type

Complete the `DefaultPermissions` function, which takes an account type, a `TAccountType`.
It returns the default permissions for that type of account, a `TPermissions`.

```pascal
DefaultPermissions(atGuest) // => [pmRead]
```

## 2. Grant permissions

Complete the `Grant` function, which takes an account's current permissions and the permissions to grant, both `TPermissions`.
It returns the account's new permissions, a `TPermissions`: the current ones together with those granted.
Granting a permission that the account already has changes nothing.

```pascal
Grant([pmRead], [pmWrite, pmDelete]) // => [pmRead, pmWrite, pmDelete]
```

## 3. Revoke permissions

Complete the `Revoke` function, which takes an account's current permissions and the permissions to revoke, both `TPermissions`.
It returns the account's new permissions, a `TPermissions`: the current ones without those revoked.
Revoking a permission that the account does not have changes nothing.

```pascal
Revoke([pmRead, pmWrite], [pmWrite, pmDelete]) // => [pmRead]
```

## 4. Check for a permission

Complete the `Check` function, which takes an account's current permissions, a `TPermissions`, and one permission, a `TPermission`.
It returns a `boolean`: `true` if the account has that permission, and `false` if it does not.

```pascal
Check([pmRead, pmWrite], pmWrite) // => true
Check([pmRead], pmDelete)         // => false
```

## 5. Check for the default permissions

Moderators want to know which accounts have had their permissions changed.

Complete the `HasDefaultPermissions` function, which takes an account type, a `TAccountType`, and the account's current permissions, a `TPermissions`.
It returns a `boolean`: `true` if the account has exactly the default permissions for its type, no more and no fewer, and `false` otherwise.

```pascal
HasDefaultPermissions(atUser, [pmRead, pmWrite]) // => true
HasDefaultPermissions(atUser, [pmRead])          // => false
```
