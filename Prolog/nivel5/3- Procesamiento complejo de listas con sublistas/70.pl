% 70. Elementos (sin contar primero ni último) estrictamente entre sus vecinos
% ?- entre_vecinos([5, 3, 4, 2, 1, 3, 2, 4], R).   % R = [2]  (el ejemplo de la guía dice [3, 4, 2, 3]; ver nota)
entre_vecinos([], []).
entre_vecinos([_], []).
entre_vecinos([_, _], []).
entre_vecinos([A, B, C|T], R) :-
    (   ( A < B, B < C ; A > B, B > C )
    ->  R = [B|R1]
    ;   R = R1
    ),
    entre_vecinos([B, C|T], R1).
