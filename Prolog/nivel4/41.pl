% 41. Select: lista de los que cumplen una condición
% ?- seleccionar([1, 2, 3, 4, 5, 6], es_par, R).   % R = [2, 4, 6]
seleccionar([], _, []).
seleccionar([H|T], P, R) :-
    ( call(P, H) -> R = [H|R1] ; R = R1 ),
    seleccionar(T, P, R1).
