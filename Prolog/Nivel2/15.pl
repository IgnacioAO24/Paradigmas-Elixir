% 15. Reemplazar todas las instancias de un elemento por otro
% ?- reemplazo([1, 2, 2, 3], 2, 9, R).   % R = [1, 9, 9, 3]
reemplazo([], _, _, []).
reemplazo([H|T], V, N, [Y|R]) :-
    ( H == V -> Y = N ; Y = H ),
    reemplazo(T, V, N, R).
