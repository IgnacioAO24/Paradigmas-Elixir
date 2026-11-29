% 14. Eliminar todas las ocurrencias de un elemento
% ?- eliminar_todas([1, 2, 2, 2, 3], 2, R).   % R = [1, 3]
eliminar_todas([], _, []).
eliminar_todas([H|T], X, R) :-
    ( H == X -> R = R1 ; R = [H|R1] ),
    eliminar_todas(T, X, R1).
