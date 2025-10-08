% Facts: bird(Name, CanFly)
bird(sparrow, yes).
bird(penguin, no).
bird(eagle, yes).
bird(ostrich, no).
bird(duck, yes).

% Rule to check if a bird can fly
can_fly(Bird) :-
    bird(Bird, yes),
    write(Bird), write(' can fly.'), nl.

can_fly(Bird) :-
    bird(Bird, no),
    write(Bird), write(' cannot fly.'), nl.
