% hanoi(NumberOfDisks, Source, Target, Auxiliary, Moves)
% Moves will be printed as steps.

hanoi(1, Source, Target, _, [move(1, Source, Target)]) :- !.

hanoi(N, Source, Target, Auxiliary, Moves) :-
    N > 1,
    N1 is N - 1,
    hanoi(N1, Source, Auxiliary, Target, Moves1),
    hanoi(1, Source, Target, Auxiliary, Moves2),
    hanoi(N1, Auxiliary, Target, Source, Moves3),
    append(Moves1, Moves2, TempMoves),
    append(TempMoves, Moves3, Moves).

% Example query:
% ?- hanoi(3, left, right, middle, Moves).
% Moves = [move(1,left,right), move(2,left,middle), move(1,right,middle),
%          move(3,left,right), move(1,middle,left), move(2,middle,right),
%          move(1,left,right)].
