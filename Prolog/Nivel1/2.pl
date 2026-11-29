
% 2.Valorabsoluto
% ?-valor_absoluto(-7, R).   % R = 7
valor_absoluto(X, X) :- X >= 0.
valor_absoluto(X, R) :- X < 0, R is -X.
