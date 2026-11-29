
% 68. Elementos estrictamente mayores que la suma de sus N antecesores inmediatos
% ?- mayores_que_antecesores([-5, 2, 4, 1, 10], 2, R).   % R = [2, 4, 10]
mayores_que_antecesores(L, N, R) :- revisar_antecesores(L, N, [], R).

% Antes: elementos ya vistos, el más reciente primero
revisar_antecesores([], _, _, []).
revisar_antecesores([H|T], N, Antes, R) :-
    tomar(N, Antes, Ult),
    sumatoria(Ult, S),
    ( H > S -> R = [H|R1] ; R = R1 ),
    revisar_antecesores(T, N, [H|Antes], R1).
