unit RegularChatbot;

{$mode ObjFPC}{$H+}

interface

function IsValidCommand(const command : string) : boolean;
function RemoveEmoji(const message : string) : string;
function CheckPhoneNumber(const number : string) : string;
function GetLinks(const message : string) : string;
function NiceToMeetYou(const fullName : string) : string;

implementation

uses SysUtils;

function IsValidCommand(const command : string) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := command = '';
end;

function RemoveEmoji(const message : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := message;
end;

function CheckPhoneNumber(const number : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := number;
end;

function GetLinks(const message : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := message;
end;

function NiceToMeetYou(const fullName : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := fullName;
end;

end.
