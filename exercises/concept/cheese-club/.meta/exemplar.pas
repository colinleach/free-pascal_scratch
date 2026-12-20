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

// Task 1

function Every(const ratings : TRatings; const test : TRatingTest) : boolean;
var
  rating : integer;
begin
  for rating in ratings do
    if not test(rating) then
      exit(false);
  result := true;
end;

function IsOneOrFive(const rating : integer) : boolean;
begin
  result := (rating = 1) or (rating = 5);
end;

function IsEmphatic(const ratings : TRatings) : boolean;
begin
  result := Every(ratings, @IsOneOrFive);
end;

// Task 2

function Filter(const customers : TCustomers; const keep : TCustomerTest) : TCustomers;
var
  customer : TRatings;
begin
  result := [];
  for customer in customers do
    if keep(customer) then
      result := Concat(result, [customer]);
end;

function Emphatics(const customers : TCustomers) : TCustomers;
begin
  result := Filter(customers, @IsEmphatic);
end;

// Task 3

function Map(const ratings : TRatings; const change : TRatingChange) : TRatings;
var
  i : integer;
begin
  result := [];
  SetLength(result, Length(ratings));
  for i := 0 to High(ratings) do
    result[i] := change(ratings[i]);
end;

function RatingToBinary(const rating : integer) : integer;
begin
  if rating = 5 then
    result := 1
  else
    result := 0;
end;

function ToBinary(const ratings : TRatings) : TRatings;
begin
  result := Map(ratings, @RatingToBinary);
end;

// Task 4

function ToBinaryMatrix(const customers : TCustomers) : TCustomers;
var
  i : integer;
begin
  result := [];
  SetLength(result, Length(customers));
  for i := 0 to High(customers) do
    result[i] := ToBinary(customers[i]);
end;

end.
