% 21. Varianza
% ?- varianza([2, 4, 4, 4, 5, 5, 7, 9], V).   % V = 4.571428571428571
varianza(L, V) :-
    media(L, M),
    suma_cuadrados(L, M, S),
    cantidad(L, N),
    V is S / (N - 1).

suma_cuadrados([], _, 0).
suma_cuadrados([H|T], M, S) :-
    suma_cuadrados(T, M, S1),
    S is S1 + (H - M) * (H - M).
