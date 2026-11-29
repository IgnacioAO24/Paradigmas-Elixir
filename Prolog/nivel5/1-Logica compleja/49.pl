% 49. Dividir en N rangos de valores del mismo ancho
% ?- rangos([8, 5, 7, 13, 2, 21, 16], 4, R).   % R = [[2, 5], [7, 8], [13, 16], [21]]
rangos(L, N, R) :-
    minimo(L, Mn), maximo(L, Mx),
    Ancho is (Mx - Mn) / N,
    quicksort(L, Ord),
    armar_rangos(Ord, Mn, Ancho, N, 0, R).

armar_rangos(_, _, _, N, N, []).
armar_rangos(L, Mn, Ancho, N, I, [G|R]) :-
    I < N,
    grupo_indice(L, Mn, Ancho, N, I, G),
    I1 is I + 1,
    armar_rangos(L, Mn, Ancho, N, I1, R).

grupo_indice([], _, _, _, _, []).
grupo_indice([X|T], Mn, Ancho, N, I, G) :-
    indice_rango(X, Mn, Ancho, N, Ix),
    ( Ix =:= I -> G = [X|G1] ; G = G1 ),
    grupo_indice(T, Mn, Ancho, N, I, G1).

indice_rango(X, Mn, Ancho, N, Ix) :-
    ( Ancho =:= 0
    -> Ix = 0
    ;  Q is truncate((X - Mn) / Ancho), Ix is min(Q, N - 1)
    ).
