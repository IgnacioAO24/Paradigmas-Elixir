
% 12. Agregar un elemento a una lista ordenada
% ?- insertar_ordenado([1, 3, 5, 7], 4, R).   % R = [1, 3, 4, 5, 7]
insertar_ordenado([], X, [X]).
insertar_ordenado([H|T], X, [X, H|T]) :- X =< H.
insertar_ordenado([H|T], X, [H|R]) :- X > H, insertar_ordenado(T, X, R).
