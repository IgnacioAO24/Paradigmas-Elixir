% 66. Los N elementos (de una lista con sublistas) más alejados del promedio
% ?- alejados([[2, 4, 10], 2, 4, [9, [2, 0], 7], 23, 13], 3, R).   % R = [23, 0, 13]
alejados(L, N, R) :-
    aplanar(L, P), media(P, M),
    pares_lejania(P, M, Ps),
    keysort(Ps, S),
    valores(S, Vs),
    tomar(N, Vs, R).

pares_lejania([], _, []).
pares_lejania([H|T], M, [K-H|R]) :- K is -abs(H - M), pares_lejania(T, M, R).
