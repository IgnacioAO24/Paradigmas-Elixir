
% 10. Media de una lista
% ?- media([1, 2, 3, 4], M).   % M = 2.5
media(L, M) :- sumatoria(L, S), cantidad(L, N), M is S / N.
