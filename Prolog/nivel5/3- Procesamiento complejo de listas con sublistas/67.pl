% 67. Unir las sublistas que tienen el mismo código (primer elemento)
% ?- unir([[2, 35, 3, 2], [1, 4, 3], [2, 5, 5], [2, 1], [1, 6]], R).
%    % R = [[2, 35, 3, 2, 5, 5, 1], [1, 4, 3, 6]]
unir([], []).
unir([[C|Vs]|Resto], [[C|Todos]|R]) :-
    separar(C, Resto, Mismos, Otros),
    juntar_valores(Mismos, Extra),
    concatenar(Vs, Extra, Todos),
    unir(Otros, R).

separar(_, [], [], []).
separar(C, [[C2|V]|T], M, O) :-
    ( C2 == C
    -> separar(C, T, M1, O), M = [V|M1]
    ;  separar(C, T, M, O1), O = [[C2|V]|O1]
    ).

juntar_valores([], []).
juntar_valores([V|T], R) :- juntar_valores(T, R1), concatenar(V, R1, R).
