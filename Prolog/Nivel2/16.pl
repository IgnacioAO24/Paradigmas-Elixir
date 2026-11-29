% 16. Mínimo de una lista
% ?- minimo([5, 3, 8], M).   % M = 3
minimo([X], X).
minimo([H|T], M) :- minimo(T, M1), M is min(H, M1).
