
% 32. Eliminar repeticiones adyacentes
% ?- sin_adyacentes([1, 1, 2, 2, 2, 3, 1, 1], R).   % R = [1, 2, 3, 1]
sin_adyacentes([], []).
sin_adyacentes([X], [X]).
sin_adyacentes([X, Y|T], R) :-
    ( X == Y
    -> sin_adyacentes([Y|T], R)
    ;  sin_adyacentes([Y|T], R1), R = [X|R1]
    ).
