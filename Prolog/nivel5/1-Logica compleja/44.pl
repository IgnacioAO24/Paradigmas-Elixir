
% 44. Eliminar los N números más cercanos al promedio (se conserva el orden)
% ?- eliminar_cercanos([1, 6, 34, 2, 3, 55, 4, 1, 12], 5, R).   % R = [1, 34, 55, 1]
eliminar_cercanos(L, N, R) :-
    media(L, P),
    pares_distancia(L, P, Ps),
    keysort(Ps, S),
    valores(S, Vs),
    tomar(N, Vs, Q),
    quitar_varios(L, Q, R).

pares_distancia([], _, []).
pares_distancia([H|T], P, [D-H|R]) :- D is abs(H - P), pares_distancia(T, P, R).

quitar_varios(L, [], L).
quitar_varios(L, [X|T], R) :- quitar_uno(L, X, L1), quitar_varios(L1, T, R).
