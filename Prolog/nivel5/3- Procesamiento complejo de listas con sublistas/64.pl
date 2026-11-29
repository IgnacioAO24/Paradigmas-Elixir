% 64. Posición (desde 1) de cada elemento de L1 en L2 (con sublistas). 0 si no está.
% ?- posiciones([3, 6, 4, 8, 7], [2, 7, [5, 3, 10, [6, 13, [11], 4, 6]]], R).   % R = [4, 6, 9, 0, 2]
posiciones(L1, L2, R) :- aplanar(L2, P), posiciones_en(L1, P, R).

posiciones_en([], _, []).
posiciones_en([X|T], P, [I|R]) :- posicion(P, X, 1, I), posiciones_en(T, P, R).

posicion([], _, _, 0).
posicion([H|T], X, I, R) :-
    ( H == X -> R = I ; I1 is I + 1, posicion(T, X, I1, R) ).
