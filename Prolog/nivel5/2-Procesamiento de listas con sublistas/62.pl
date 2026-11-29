% 60 y 62. Profundidad (nivel) de la primera ocurrencia de N. 0 si no está.
% ?- profundidad([3, [5, 6], [[5], [7, 3]]], 7, P).   % P = 3
profundidad(L, N, P) :- buscar_prof(L, N, 1, P).

buscar_prof([], _, _, 0).
buscar_prof([H|T], N, Nivel, P) :-
    (   is_list(H) -> Nivel1 is Nivel + 1, buscar_prof(H, N, Nivel1, R)
    ;   H == N     -> R = Nivel
    ;   R = 0
    ),
    ( R =\= 0 -> P = R ; buscar_prof(T, N, Nivel, P) ).
