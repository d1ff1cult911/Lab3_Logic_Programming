:- use_module(library(lists)).

% =========================
% СОСТОЯНИЕ
% =========================

% state(Farmer, Wolf, Goat, Cabbage)

initial(state(left,left,left,left)).
goal(state(right,right,right,right)).

% =========================
% БЕЗОПАСНОСТЬ
% =========================

safe(state(F,W,G,C)) :-
    (W \= G ; F = W),
    (G \= C ; F = G).

% =========================
% ПЕРЕХОДЫ
% =========================

move(state(F,F,G,C), state(F2,F2,G,C)) :-
    opposite(F,F2),
    safe(state(F2,F2,G,C)).

move(state(F,W,F,C), state(F2,W,F2,C)) :-
    opposite(F,F2),
    safe(state(F2,W,F2,C)).

move(state(F,W,G,F), state(F2,W,G,F2)) :-
    opposite(F,F2),
    safe(state(F2,W,G,F2)).

move(state(F,W,G,C), state(F2,W,G,C)) :-
    opposite(F,F2),
    safe(state(F2,W,G,C)).

opposite(left,right).
opposite(right,left).

% =========================
% DFS
% =========================

dfs(Path) :-
    initial(Start),
    dfs_visit(Start, [Start], Path).

dfs_visit(State, Visited, Path) :-
    goal(State),
    reverse(Visited, Path).

dfs_visit(State, Visited, Path) :-
    move(State, Next),
    \+ member(Next, Visited),
    dfs_visit(Next, [Next|Visited], Path).

% =========================
% BFS
% =========================

bfs(Path) :-
    initial(Start),
    bfs_queue([[Start]], Path).

bfs_queue([[State|Rest]|_], Path) :-
    goal(State),
    reverse([State|Rest], Path).

bfs_queue([[State|Rest]|Other], Path) :-
    findall([Next,State|Rest],
        (move(State, Next),
         \+ member(Next, [State|Rest])),
        NewPaths),
    append(Other, NewPaths, Queue),
    bfs_queue(Queue, Path).

% =========================
% АНАЛИЗ (УРОВЕНЬ 2)
% =========================

% длина пути
path_length(Path, Length) :-
    length(Path, Length).

% сравнение DFS и BFS
compare_search :-
    dfs(Path1),
    bfs(Path2),

    path_length(Path1, L1),
    path_length(Path2, L2),

    write("DFS length: "), write(L1), nl,
    write("BFS length: "), write(L2), nl.

% =========================
% КРАСИВЫЙ ВЫВОД
% =========================

print_state(state(F,W,G,C)) :-
    write("Farmer: "), write(F), write(", "),
    write("Wolf: "), write(W), write(", "),
    write("Goat: "), write(G), write(", "),
    write("Cabbage: "), write(C), nl.

print_path([]).
print_path([H|T]) :-
    print_state(H),
    print_path(T).

% =========================
% ГОТОВОЕ РЕШЕНИЕ
% =========================

solve_dfs :-
    dfs(Path),
    write("DFS solution:"), nl,
    print_path(Path).

solve_bfs :-
    bfs(Path),
    write("BFS solution:"), nl,
    print_path(Path).