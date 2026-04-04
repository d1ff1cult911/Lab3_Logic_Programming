:- consult(knowledge_base).

% =========================
% БАЗОВЫЕ ПРЕДИКАТЫ
% =========================

has(P, S) :- symptom(P, S).

not_has(P, S) :- \+ has(P, S).

% =========================
% ПРОВЕРКА СОВПАДЕНИЯ
% =========================

match_all(_, []).
match_all(P, [H|T]) :-
    has(P, H),
    match_all(P, T).

% частичное совпадение
count_matches(_, [], 0).
count_matches(P, [H|T], N) :-
    has(P, H),
    count_matches(P, T, N1),
    N is N1 + 1.

count_matches(P, [H|T], N) :-
    not_has(P, H),
    count_matches(P, T, N).

% =========================
% ДИАГНОСТИКА
% =========================

% полный диагноз (уровень 1)
diagnosis(P, D) :-
    rule(D, Symptoms),
    match_all(P, Symptoms).

% вероятность (доля совпадений)
confidence(P, D, C) :-
    rule(D, Symptoms),
    count_matches(P, Symptoms, Match),
    length(Symptoms, Total),
    Total > 0,
    C is Match / Total.

% =========================
% ЛУЧШИЙ ДИАГНОЗ
% =========================

best_diagnosis(P, BestD, BestC) :-
    findall((D,C), confidence(P,D,C), List),
    max_conf(List, (BestD, BestC)).

max_conf([X], X).
max_conf([(D1,C1),(D2,C2)|T], Max) :-
    (C1 >= C2 ->
        max_conf([(D1,C1)|T], Max)
    ;
        max_conf([(D2,C2)|T], Max)
    ).

% =========================
% ОБЪЯСНЕНИЕ
% =========================

explain(P, D, Text) :-
    rule(D, Symptoms),
    findall(S, has(P,S), Present),
    atomic_list_concat(Present, ', ', SList),
    format(atom(Text),
        'Пациент ~w имеет симптомы: ~w. Диагноз: ~w',
        [P, SList, D]).

% =========================
% ТРАССИРОВКА
% =========================

trace_diagnosis(P, D) :-
    rule(D, Symptoms),
    write('Диагноз: '), write(D), nl,
    trace_list(P, Symptoms).

trace_list(_, []).
trace_list(P, [H|T]) :-
    (has(P,H) ->
        write(H), write(' : YES'), nl
    ;
        write(H), write(' : NO'), nl
    ),
    trace_list(P, T).

% =========================
% АНАЛИТИКА
% =========================

% количество симптомов
symptom_count(P, N) :-
    findall(S, has(P,S), L),
    length(L, N).

% критическое состояние
critical_condition(P) :-
    has(P, S),
    critical(S).

% =========================
% ВАЛИДАЦИЯ
% =========================

% конфликт: два диагноза с высокой уверенностью
conflict(P) :-
    confidence(P, D1, C1),
    confidence(P, D2, C2),
    D1 \= D2,
    C1 > 0.8,
    C2 > 0.8.

no_conflicts :-
    \+ conflict(_).

% покрытие
covered(P) :-
    confidence(P, _, C),
    C > 0.

% проверка всех пациентов
all_covered :-
    \+ (patient(P), \+ covered(P)).