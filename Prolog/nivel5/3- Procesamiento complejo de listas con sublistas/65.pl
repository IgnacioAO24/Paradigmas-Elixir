% 65. Dejar todas las sublistas en el nivel 1
% ?- nivelar([1, [2, 3], [[4], 5, 6, [7, 8]], 9, [10, 11]], R).
%    % R = [[1, 9], [2, 3], [5, 6], [4], [7, 8], [10, 11]]
nivelar(L, R) :- listas_de(L, Ls), quitar_vacias(Ls, R).

listas_de(L, [Atomos|Resto]) :-
    atomos_de(L, Atomos),
    hijas_de(L, Hijas),
    listas_de_hijas(Hijas, Resto).

hijas_de([], []).
hijas_de([H|T], R) :- hijas_de(T, R1), ( is_list(H) -> R = [H|R1] ; R = R1 ).

listas_de_hijas([], []).
listas_de_hijas([H|T], R) :-
    listas_de(H, A), listas_de_hijas(T, B), concatenar(A, B, R).

quitar_vacias([], []).
quitar_vacias([H|T], R) :- ( H == [] -> R = R1 ; R = [H|R1] ), quitar_vacias(T, R1).
