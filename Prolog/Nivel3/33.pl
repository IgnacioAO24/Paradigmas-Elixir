% 33. Evaluar un polinomio. El primer coeficiente es el término independiente:
%     (2 5 4 50 3) con x = 3  ->  2 + 5x + 4x^2 + 50x^3 + 3x^4
% ?- evaluar_polinomio(3, [2, 5, 4, 50, 3], R).   % R = 1646
evaluar_polinomio(_, [], 0).
evaluar_polinomio(X, [H|T], R) :- evaluar_polinomio(X, T, R1), R is H + X * R1.
