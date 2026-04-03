:- consult('lab3.pl').

run_queries :-

    write("DFS:"), nl,
    solve_dfs, nl,

    write("BFS:"), nl,
    solve_bfs, nl,

    write("Comparison:"), nl,
    compare_search.