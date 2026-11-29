% 63. Todos los prefijos de una lista
% ?- prefijos([3, 2, 6, 5], R).   % R = [[], [3], [3, 2], [3, 2, 6], [3, 2, 6, 5]]
prefijos([], [[]]).
prefijos([H|T], [[]|R]) :- prefijos(T, P), anteponer(H, P, R).

anteponer(_, [], []).
anteponer(X, [P|T], [[X|P]|R]) :- anteponer(X, T, R).
