
% 6. Sumatoria
% ?- sumatoria([1, 2, 3, 4], S).   % S = 10
sumatoria([], 0).
sumatoria([H|T], S) :- sumatoria(T, S1), S is S1 + H.
