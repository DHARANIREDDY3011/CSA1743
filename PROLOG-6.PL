% Facts
female(dharani).
female(sneha).
female(chinni).
female(saranya).
male(aditya).
male(krutin).
male(pandu).

% Parent relationships
parent(dharani, krutin).
parent(aditya, krutin).
parent(aditya, sneha).
parent(krutin, chinni).
parent(krutin, saranya).
parent(sneha, pandu).

% Rules
mother(X, Y) :-
    female(X),
    parent(X, Y).

father(X, Y) :-
    male(X),
    parent(X, Y).

grandfather(X, Y) :-
    male(X),
    parent(X, Z),
    parent(Z, Y).

grandmother(X, Y) :-
    female(X),
    parent(X, Z),
    parent(Z, Y).

sister(X, Y) :-
    female(X),
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

brother(X, Y) :-
    male(X),
    parent(Z, X),
    parent(Z, Y),
    X \= Y.
