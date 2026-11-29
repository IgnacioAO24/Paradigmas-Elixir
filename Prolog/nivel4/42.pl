% 42. Collect (Map): aplicar una función a cada elemento
% ?- collect([1, 2, 3], al_cuadrado, R).   % R = [1, 4, 9]
al_cuadrado(X, Y) :- Y is X * X.

collect([], _, []).
collect([H|T], F, [Y|R]) :- call(F, H, Y), collect(T, F, R).
