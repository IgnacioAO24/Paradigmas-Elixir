
% 20. Los N primeros números primos, en una lista
% ?- n_primos(5, L).   % L = [2, 3, 5, 7, 11]
primo(N) :- N > 1, sin_divisor(N, 2).

sin_divisor(N, D) :- D * D > N.
sin_divisor(N, D) :- D * D =< N, N mod D =\= 0, D1 is D + 1, sin_divisor(N, D1).

n_primos(N, L) :- primos_desde(2, N, L).

primos_desde(_, 0, []).
primos_desde(C, F, L) :-
    F > 0,
    C1 is C + 1,
    ( primo(C)
    -> F1 is F - 1, L = [C|R], primos_desde(C1, F1, R)
    ;  primos_desde(C1, F, L)
    ).
