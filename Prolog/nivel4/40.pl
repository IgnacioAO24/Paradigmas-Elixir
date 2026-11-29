% 40. Sumatoria de los que cumplen una condición
% ?- suma_si([1, 2, 3, 4, 5, 6], es_par, S).   % S = 12
suma_si([], _, 0).
suma_si([H|T], P, S) :-
    suma_si(T, P, S1),
    ( call(P, H) -> S is S1 + H ; S = S1 ).
