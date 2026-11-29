% 53. Evaluar una expresión prefija anidada
% ?- evaluar([*, [+, 4, 6], 4], R).   % R = 40
evaluar(N, N) :- number(N).
evaluar([Op, A, B], R) :- evaluar(A, X), evaluar(B, Y), aplicar_op(Op, X, Y, R).

aplicar_op(+, X, Y, R) :- R is X + Y.
aplicar_op(-, X, Y, R) :- R is X - Y.
aplicar_op(*, X, Y, R) :- R is X * Y.
