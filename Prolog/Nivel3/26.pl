% 26. Decimal a binario (lista de 0 y 1)
% ?- decimal_a_binario(11, B).   % B = [1, 0, 1, 1]
decimal_a_binario(0, [0]).
decimal_a_binario(N, B) :- N > 0, a_binario(N, [], B).

a_binario(0, Acc, Acc).
a_binario(N, Acc, B) :-
    N > 0,
    Bit is N mod 2,
    N1 is N // 2,
    a_binario(N1, [Bit|Acc], B).
