% 13. Sumatoria de las tres primeras potencias
% ?- suma_potencias(2, R).   % R = 14
suma_potencias(N, R) :- R is N + N * N + N * N * N.
