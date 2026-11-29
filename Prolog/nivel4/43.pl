
% 43. Intercalar según una función de orden: call(F, X, Y) es verdadero si X va antes que Y
% ?- intercalar_segun([1, 3, 5], [2, 4, 6], menor_igual, R).   % R = [1, 2, 3, 4, 5, 6]
menor_igual(X, Y) :- X =< Y.
mayor_igual(X, Y) :- X >= Y.

intercalar_segun([], B, _, B).
intercalar_segun([H|T], [], _, [H|T]).
intercalar_segun([X|TX], [Y|TY], F, R) :-
    ( call(F, X, Y)
    -> intercalar_segun(TX, [Y|TY], F, R1), R = [X|R1]
    ;  intercalar_segun([X|TX], TY, F, R1), R = [Y|R1]
    ).
