
% 29. Número (1 a 3) que más aparece y su frecuencia (empate: el más chico)
% ?- frecuente([1, 2, 2, 3, 3, 3], R).   % R = par(3, 3)
frecuente(L, par(N, F)) :-
    cuantas(L, 1, C1), cuantas(L, 2, C2), cuantas(L, 3, C3),
    (   C1 >= C2, C1 >= C3 -> N = 1, F = C1
    ;   C2 >= C3           -> N = 2, F = C2
    ;   N = 3, F = C3
    ).
