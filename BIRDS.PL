% --- Facts ---
can_fly(sparrow).
can_fly(eagle).
can_fly(pigeon).
can_fly(parrot).
cannot_fly(penguin).
cannot_fly(ostrich).
cannot_fly(kiwi).

% --- Rules ---
flies(X) :- can_fly(X), write(X), write(' can fly.'), nl.
flies(X) :- cannot_fly(X), write(X), write(' cannot fly.'), nl.
flies(X) :- \+ can_fly(X), \+ cannot_fly(X), write('Unknown bird.'), nl.

% --- Query start ---
start :-
    write('Enter bird name (in lowercase): '),
    read(Bird),
    flies(Bird).
