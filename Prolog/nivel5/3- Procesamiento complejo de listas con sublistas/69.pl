% 69. Por nivel de anidamiento, los números repetidos (sin duplicar)
% ?- repetidos_por_nivel([1, 2, [3, 1, 4], 1, [5, [6, 6], 3, 3], [4, 7]], R).   % R = [[1], [3, 4], [6]]
% ?- repetidos_por_nivel([1, 2, [3, 4], [5, [6, 6]]], R).                       % R = [[], [], [6]]
repetidos_por_nivel(M, R) :- niveles(M, Ns), repetidos_niveles(Ns, R).

% niveles(L, Ns): lista con los números del nivel 1, del nivel 2, ...
niveles(L, R) :-
    atomos_de(L, A),
    contenido_hijas(L, Sig),
    ( Sig == [] -> R = [A] ; niveles(Sig, Rs), R = [A|Rs] ).

contenido_hijas([], []).
contenido_hijas([H|T], R) :-
    contenido_hijas(T, R1),
    ( is_list(H) -> concatenar(H, R1, R) ; R = R1 ).

repetidos_niveles([], []).
repetidos_niveles([N|T], [R|Rs]) :- repetidos(N, R), repetidos_niveles(T, Rs).

repetidos(L, R) :- con_mas_de_uno(L, L, R0), unicos(R0, R).

con_mas_de_uno([], _, []).
con_mas_de_uno([H|T], L, R) :-
    cuantas(L, H, C),
    ( C > 1 -> R = [H|R1] ; R = R1 ),
    con_mas_de_uno(T, L, R1).

unicos([], []).
unicos([H|T], [H|R]) :- eliminar_todas(T, H, T1), unicos(T1, R).
