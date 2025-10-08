% state(Monkey, Box, HasBanana)
move(state(door, window, no), walk, state(window, window, no)).
move(state(window, window, no), push_box, state(banana, banana, no)).
move(state(banana, banana, no), climb_box, state(on_box, banana, no)).
move(state(on_box, banana, no), take_banana, state(on_box, banana, yes)).

goal(state(_, _, yes)).

solve :- 
    move(S1, A1, S2),
    move(S2, A2, S3),
    move(S3, A3, S4),
    move(S4, A4, G),
    goal(G),
    write([A1, A2, A3, A4]).
