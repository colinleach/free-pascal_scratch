unit RegularChatbot;

{$mode ObjFPC}{$H+}

interface

function IsValidCommand(const command : string) : boolean;
function RemoveEmoji(const message : string) : string;
function CheckPhoneNumber(const number : string) : string;
function GetLinks(const message : string) : string;
function NiceToMeetYou(const fullName : string) : string;

implementation

uses RegExpr;

function IsValidCommand(const command : string) : boolean;
begin
  result := ExecRegExpr('(?i)^chatbot\b', command);
end;

function RemoveEmoji(const message : string) : string;
begin
  result := ReplaceRegExpr('emoji\d+', message, '', false);
end;

function CheckPhoneNumber(const number : string) : string;
begin
  if ExecRegExpr('^\(\+\d{2}\) \d{3}-\d{3}-\d{3}$', number) then
    result := 'Thanks! You can now download me to your phone.'
  else
    result := 'Oops, it seems like I cannot reach out to ' + number;
end;

function GetLinks(const message : string) : string;
var
  re : TRegExpr;
begin
  result := '';
  re := TRegExpr.Create('(\w+\.)+\w+');
  try
    if re.Exec(message) then
      repeat
        if result <> '' then
          result := result + ', ';
        result := result + re.Match[0];
      until not re.ExecNext;
  finally
    re.Free;
  end;
end;

function NiceToMeetYou(const fullName : string) : string;
begin
  result := 'Nice to meet you, ' + ReplaceRegExpr('^(\w+), (\w+)$', fullName, '$2 $1', true);
end;

end.
