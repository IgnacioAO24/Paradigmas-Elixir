% 46. Eliminar los N mayores (se conserva el orden)
% ?- eliminar_mayores([1, 6, 34, 2, 3, 55, 4, 1, 12], 4, R).   % R = [1, 2, 3, 4, 1]
eliminar_mayores(L, N, R) :-
    pares_negativos(L, Ps),
    keysort(Ps, S),
    valores(S, Vs),
    tomar(N, Vs, Q),
    quitar_varios(L, Q, R).

pares_negativos([], []).
pares_negativos([H|T], [K-H|R]) :- K is -H, pares_negativos(T, R).
