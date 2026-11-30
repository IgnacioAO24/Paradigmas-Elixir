suma([], 0).
suma([X|T], S) :- suma(T, S0), S is S0 + X.

tomar(0, _, []).
tomar(N, [], []) :- N > 0.
tomar(N, [X|T], [X|R]) :- N > 0, N1 is N - 1, tomar(N1, T, R).

mayores_que_suma(L, N, R) :- mayores(L, [], N, R).

mayores([], _, _, []).
mayores([X|T], Ant, N, [X|R]) :-
    tomar(N, Ant, U), suma(U, S), X > S,
    mayores(T, [X|Ant], N, R).
mayores([X|T], Ant, N, R) :-
    tomar(N, Ant, U), suma(U, S), X =< S,
    mayores(T, [X|Ant], N, R).

separar([], [], []).
separar([X|T], Ns, Ss) :- is_list(X), separar(T, Ns, Ss0), append(X, Ss0, Ss).
separar([X|T], [X|Ns], Ss) :- \+ is_list(X), separar(T, Ns, Ss).

niveles([], []).
niveles([X|T], [Nums|Resto]) :-
    separar([X|T], Nums, Subs),
    niveles(Subs, Resto).

cuenta(_, [], 0).
cuenta(X, [Y|T], K) :- X == Y, cuenta(X, T, K0), K is K0 + 1.
cuenta(X, [Y|T], K) :- X \== Y, cuenta(X, T, K).

pertenece(X, [Y|_]) :- X == Y.
pertenece(X, [Y|T]) :- X \== Y, pertenece(X, T).

repetidos(L, R) :- rep(L, L, [], R).

rep([], _, Acc, R) :- reverse(Acc, R).
rep([X|T], L, Acc, R) :-
    cuenta(X, L, K), K > 1, \+ pertenece(X, Acc),
    rep(T, L, [X|Acc], R).
rep([X|T], L, Acc, R) :- cuenta(X, L, K), K =< 1, rep(T, L, Acc, R).
rep([X|T], L, Acc, R) :- pertenece(X, Acc), rep(T, L, Acc, R).

repetidos_por_nivel(M, R) :- niveles(M, N), rep_niveles(N, R).

rep_niveles([], []).
rep_niveles([L|T], [R|Rs]) :- repetidos(L, R), rep_niveles(T, Rs).