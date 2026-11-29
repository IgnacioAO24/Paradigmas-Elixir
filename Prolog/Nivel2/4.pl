% 4. Enésima potencia (N >= 0)
% ?- potencia(2, 10, R).   % R = 1024
potencia(_, 0, 1).
potencia(X, N, R) :- N > 0, N1 is N - 1, potencia(X, N1, R1), R is X * R1.
