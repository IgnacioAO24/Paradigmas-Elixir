% 35. Conjuntos (listas sin repetidos)
% ?- union_c([1, 2, 3], [2, 3, 4], R).                 % R = [1, 2, 3, 4]
% ?- interseccion([1, 2, 3], [2, 3, 4], R).            % R = [2, 3]
% ?- diferencia([1, 2, 3], [2, 3, 4], R).              % R = [1]
% ?- diferencia_simetrica([1, 2, 3], [2, 3, 4], R).    % R = [1, 4]
union_c(A, B, R) :- diferencia(B, A, D), concatenar(A, D, R).

interseccion([], _, []).
interseccion([H|T], B, R) :-
    ( existe(B, H) -> R = [H|R1] ; R = R1 ),
    interseccion(T, B, R1).

diferencia([], _, []).
diferencia([H|T], B, R) :-
    ( existe(B, H) -> R = R1 ; R = [H|R1] ),
    diferencia(T, B, R1).

diferencia_simetrica(A, B, R) :-
    diferencia(A, B, D1), diferencia(B, A, D2), concatenar(D1, D2, R).
