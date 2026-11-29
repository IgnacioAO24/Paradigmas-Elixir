
% 30. Mayor valor de Fibonacci menor que N
% ?- fib_menor(10, R).   % R = 8
fib_menor(N, R) :- N > 0, buscar_fib(N, 0, 1, R).

buscar_fib(N, A, B, A) :- B >= N.
buscar_fib(N, A, B, R) :- B < N, C is A + B, buscar_fib(N, B, C, R).
