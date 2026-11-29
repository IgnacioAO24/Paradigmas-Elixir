
% 39. Cantidad de elementos que cumplen una condición
% ?- cantidad_de([1, 2, 3, 4, 5, 6], es_par, N).   % N = 3
es_par(X) :- X mod 2 =:= 0.

cantidad_de([], _, 0).
cantidad_de([H|T], P, N) :-
    cantidad_de(T, P, N1),
    ( call(P, H) -> N is N1 + 1 ; N = N1 ).
