
% Facts: person(Name, DOB)
% DOB format: date(Day, Month, Year)

person('Alice Johnson', date(12, may, 1998)).
person('Bob Smith', date(3, november, 1985)).
person('Charlie Brown', date(25, july, 2001)).
person('Diana King', date(1, january, 1990)).
person('Ethan Lee', date(15, march, 1995)).
% Rules

% Find a person's date of birth
dob(Name, date(D, M, Y)) :-
    person(Name, date(D, M, Y)).

% Find all people born in a given year
born_in_year(Year, Name) :-
    person(Name, date(_, _, Year)).

% Find all people born in a given month
born_in_month(Month, Name) :-
    person(Name, date(_, Month, _)).
