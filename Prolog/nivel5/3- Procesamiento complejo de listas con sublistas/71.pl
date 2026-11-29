% 71. Promedio de los valores de cada nivel de anidamiento
% ?- promedios_niveles([2, [3, 2, 2], 4, [2, [2, 3], 6], 3, [4, 4]], R).   % R = [3.0, 3.29, 2.5]
promedios_niveles(M, R) :- niveles(M, Ns), promedios_de(Ns, R).

promedios_de([], []).
promedios_de([N|T], R) :-
    ( N == []
    -> promedios_de(T, R)
    ;  media(N, P), Red is round(P * 100) / 100.0,
       promedios_de(T, R1), R = [Red|R1]
    ).
