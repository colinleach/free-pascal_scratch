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

function GetItem(const stack : TStack; const position : integer) : integer;
begin
  result := stack[position];
end;

function SetItem(const stack : TStack; const position, replacementCard : integer) : TStack;
begin
  result := Copy(stack);
  result[position] := replacementCard;
end;

function InsertItemAtTop(const stack : TStack; const newCard : integer) : TStack;
begin
  result := Concat(stack, [newCard]);
end;

function RemoveItem(const stack : TStack; const position : integer) : TStack;
begin
  result := stack;
  Delete(result, position, 1);
end;

function RemoveItemFromTop(const stack : TStack) : TStack;
begin
  result := Copy(stack, 0, High(stack));
end;

function InsertItemAtBottom(const stack : TStack; const newCard : integer) : TStack;
begin
  result := Concat([newCard], stack);
end;

function RemoveItemAtBottom(const stack : TStack) : TStack;
begin
  result := Copy(stack, 1);
end;

function CheckSizeOfStack(const stack : TStack; const stackSize : integer) : boolean;
begin
  result := Length(stack) = stackSize;
end;

end.
