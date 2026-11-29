% 51. Pares A-B donde A es divisor (distinto) de B
% ?- pares_divisores([3, 6, 2, 10, 5], R).   % R = [3-6, 2-6, 2-10, 5-10]
pares_divisores(L, R) :- por_cada_b(L, L, R).

por_cada_b([], _, []).
por_cada_b([B|T], L, R) :-
    divisores_de(B, L, Ds),
    por_cada_b(T, L, R1),
    concatenar(Ds, R1, R).

divisores_de(_, [], []).
divisores_de(B, [A|T], R) :-
    ( A =\= B, B mod A =:= 0 -> R = [A-B|R1] ; R = R1 ),
    divisores_de(B, T, R1).
