
% 11. Agregar un elemento en una posición dada (desde 1)
% ?- agregar_pos([1, 2, 3], 9, 2, R).   % R = [1, 9, 2, 3]
agregar_pos(L, X, 1, [X|L]).
agregar_pos([], X, P, [X]) :- P > 1.
agregar_pos([H|T], X, P, [H|R]) :- P > 1, P1 is P - 1, agregar_pos(T, X, P1, R).
