% --- Graph representation ---
edge(a, b).
edge(a, c).
edge(b, d).
edge(c, e).
edge(d, f).
edge(e, f).

% --- BFS algorithm ---
bfs([[Goal|Path]|_], Goal, [Goal|Path]).
bfs([[Node|Path]|Rest], Goal, Result) :-
    findall([Next,Node|Path],
            (edge(Node, Next), \+ member(Next, [Node|Path])),
            NewPaths),
    append(Rest, NewPaths, Queue),
    bfs(Queue, Goal, Result).

bfs(Start, Goal, Path) :- bfs([[Start]], Goal, Rev), reverse(Rev, Path).

% --- Run example ---
% ?- bfs(a, f, Path).
% Path = [a, b, d, f].
