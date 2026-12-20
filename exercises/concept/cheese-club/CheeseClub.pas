unit CheeseClub;

{$mode ObjFPC}{$H+}

interface

type
  TRatings = array of integer;
  TCustomers = array of TRatings;

  TRatingTest = function(const rating : integer) : boolean;
  TCustomerTest = function(const ratings : TRatings) : boolean;
  TRatingChange = function(const rating : integer) : integer;

function Every(const ratings : TRatings; const test : TRatingTest) : boolean;
function IsEmphatic(const ratings : TRatings) : boolean;
function Filter(const customers : TCustomers; const keep : TCustomerTest) : TCustomers;
function Emphatics(const customers : TCustomers) : TCustomers;
function Map(const ratings : TRatings; const change : TRatingChange) : TRatings;
function ToBinary(const ratings : TRatings) : TRatings;
function ToBinaryMatrix(const customers : TCustomers) : TCustomers;

implementation

uses SysUtils;

function Every(const ratings : TRatings; const test : TRatingTest) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Assigned(test) and (Length(ratings) > 0);
end;

function IsEmphatic(const ratings : TRatings) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(ratings) > 0;
end;

function Filter(const customers : TCustomers; const keep : TCustomerTest) : TCustomers;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Copy(customers, 0, Ord(Assigned(keep)));
end;

function Emphatics(const customers : TCustomers) : TCustomers;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := customers;
end;

function Map(const ratings : TRatings; const change : TRatingChange) : TRatings;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Copy(ratings, 0, Ord(Assigned(change)));
end;

function ToBinary(const ratings : TRatings) : TRatings;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := ratings;
end;

function ToBinaryMatrix(const customers : TCustomers) : TCustomers;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := customers;
end;

end.
