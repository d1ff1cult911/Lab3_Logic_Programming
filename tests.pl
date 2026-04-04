:- consult(inference).

run_tests :-
    test1,
    test2,
    test3,
    test4,
    test5,
    test6,
    test7.

test1 :-
    diagnosis(p1, flu),
    write('Test1 OK'), nl.

test2 :-
    confidence(p2, migraine, C),
    write('Confidence migraine p2: '), write(C), nl.

test3 :-
    best_diagnosis(p4, D, C),
    write('Best diagnosis p4: '), write(D),
    write(' '), write(C), nl.

test4 :-
    explain(p3, measles, T),
    write(T), nl.

test5 :-
    trace_diagnosis(p6, covid19).

test6 :-
    (no_conflicts -> write('No conflicts OK'); write('Conflicts found')), nl.

test7 :-
    (all_covered -> write('All covered OK'); write('Not covered')), nl.