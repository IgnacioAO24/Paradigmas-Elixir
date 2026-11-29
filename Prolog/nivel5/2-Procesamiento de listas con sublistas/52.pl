% 52. Cantidad de listas (incluida la principal)
% ?- cantidad_listas([1, [2, 3], [[4]]], N).   % N = 4
cantidad_listas(X, N) :-
    ( is_list(X) -> listas_en(X, N1), N is N1 + 1 ; N = 0 ).

listas_en([], 0).
listas_en([H|T], N) :- cantidad_listas(H, N1), listas_en(T, N2), N is N1 + N2.
