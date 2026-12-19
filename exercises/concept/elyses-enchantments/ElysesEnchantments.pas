unit ElysesEnchantments;

{$mode ObjFPC}{$H+}

interface

type
  TStack = array of integer;

function GetItem(const stack : TStack; const position : integer) : integer;
function SetItem(const stack : TStack; const position, replacementCard : integer) : TStack;
function InsertItemAtTop(const stack : TStack; const newCard : integer) : TStack;
function RemoveItem(const stack : TStack; const position : integer) : TStack;
function RemoveItemFromTop(const stack : TStack) : TStack;
function InsertItemAtBottom(const stack : TStack; const newCard : integer) : TStack;
function RemoveItemAtBottom(const stack : TStack) : TStack;
function CheckSizeOfStack(const stack : TStack; const stackSize : integer) : boolean;

implementation

uses SysUtils;

function GetItem(const stack : TStack; const position : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(stack) + position;
end;

function SetItem(const stack : TStack; const position, replacementCard : integer) : TStack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [Length(stack), position, replacementCard];
end;

function InsertItemAtTop(const stack : TStack; const newCard : integer) : TStack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [Length(stack), newCard];
end;

function RemoveItem(const stack : TStack; const position : integer) : TStack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [Length(stack), position];
end;

function RemoveItemFromTop(const stack : TStack) : TStack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [Length(stack)];
end;

function InsertItemAtBottom(const stack : TStack; const newCard : integer) : TStack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [Length(stack), newCard];
end;

function RemoveItemAtBottom(const stack : TStack) : TStack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := [Length(stack)];
end;

function CheckSizeOfStack(const stack : TStack; const stackSize : integer) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(stack) < stackSize;
end;

end.
