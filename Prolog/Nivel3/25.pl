
% 25. Suma de dos binarios
% ?- suma_binaria([1, 0, 1, 1], [1, 1], R).   % R = [1, 1, 1, 0]
suma_binaria(A, B, R) :-
    invertir(A, RA), invertir(B, RB),
    sumar_rev(RA, RB, 0, [], R).

% sumar_rev(A, B, Carry, Acc, R): A y B van del bit menos significativo al más significativo
sumar_rev([], [], C, Acc, R) :- ( C =:= 0 -> R = Acc ; R = [C|Acc] ).
sumar_rev([], [B|TB], C, Acc, R) :- sumar_rev([0], [B|TB], C, Acc, R).
sumar_rev([A|TA], [], C, Acc, R) :- sumar_rev([A|TA], [0], C, Acc, R).
sumar_rev([A|TA], [B|TB], C, Acc, R) :-
    S is A + B + C,
    Bit is S mod 2,
    C1 is S // 2,
    sumar_rev(TA, TB, C1, [Bit|Acc], R).

