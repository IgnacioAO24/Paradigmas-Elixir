% 17. Máximo de una lista
% ?- maximo([5, 3, 8], M).   % M = 8
maximo([X], X).
maximo([H|T], M) :- maximo(T, M1), M is max(H, M1).
