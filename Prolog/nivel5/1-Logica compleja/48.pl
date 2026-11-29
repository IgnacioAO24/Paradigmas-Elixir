% 48. Pares Numero-Frecuencia, de mayor a menor frecuencia
% ?- frecuencias([1, 2, 2, 3, 3, 3, 4], R).   % R = [3-3, 2-2, 1-1, 4-1]
frecuencias(L, R) :-
    contar_pares(L, P),
    con_clave_negativa(P, K),
    keysort(K, S),
    valores(S, R).

contar_pares([], []).
contar_pares([H|T], [H-F|R]) :-
    cuantas(T, H, C), F is C + 1,
    eliminar_todas(T, H, T1),
    contar_pares(T1, R).

con_clave_negativa([], []).
con_clave_negativa([N-F|T], [K-(N-F)|R]) :- K is -F, con_clave_negativa(T, R).
