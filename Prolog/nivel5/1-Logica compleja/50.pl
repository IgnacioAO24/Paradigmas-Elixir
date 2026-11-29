% 50. ¿A es prefijo, postfijo, infijo de B o ninguno?
% ?- relacion([2, 3], [1, 2, 3, 4], R).   % R = infijo
relacion(A, B, R) :-
    (   prefijo(A, B) -> R = prefijo
    ;   invertir(A, RA), invertir(B, RB), prefijo(RA, RB) -> R = postfijo
    ;   secuencia(A, B) -> R = infijo
    ;   R = ninguna
    ).
