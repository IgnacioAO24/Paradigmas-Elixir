suma([], 0).
suma([X|T], S) :- suma(T, S0), S is S0 + X.

entre(A, B, C) :- B > A, B < C.
entre(A, B, C) :- B < A, B > C.

entre_vecinos([A,B,C|T], [B|R]) :- entre(A,B,C), entre_vecinos([B,C|T], R).
entre_vecinos([A,B,C|T], R)     :- \+ entre(A,B,C), entre_vecinos([B,C|T], R).
entre_vecinos([], []).
entre_vecinos([_], []).
entre_vecinos([_,_], []).

separar([], [], []).
separar([X|T], Ns, Ss) :- is_list(X), separar(T, Ns, Ss0), append(X, Ss0, Ss).
separar([X|T], [X|Ns], Ss) :- \+ is_list(X), separar(T, Ns, Ss).

niveles([], []).
niveles([X|T], [Nums|Resto]) :-
    separar([X|T], Nums, Subs),
    niveles(Subs, Resto).

promedios(M, R) :- niveles(M, N), prom_niveles(N, R).

prom_niveles([], []).
prom_niveles([[]|T], R) :- prom_niveles(T, R).
prom_niveles([[X|Xs]|T], [P|R]) :-
    suma([X|Xs], S),
    length([X|Xs], K),
    P is S / K * 1.0,
    prom_niveles(T, R).