% 22. Moda (en empate gana el primero)
% ?- moda([1, 2, 2, 3, 3, 3], M).   % M = 3
moda([H|T], M) :- mejor_moda([H|T], [H|T], H, 0, M).

mejor_moda(_, [], M, _, M).
mejor_moda(L, [H|T], Mejor, MejorC, M) :-
    cuantas(L, H, C),
    ( C > MejorC
    -> mejor_moda(L, T, H, C, M)
    ;  mejor_moda(L, T, Mejor, MejorC, M)
    ).
