# 23. Devuelva la cantidad de números que contiene una lista.

% 5 y 23. Cantidad de elementos de una lista
% ?- cantidad([4, 8, 15], N).   % N = 3
cantidad([], 0).
cantidad([_|T], N) :- cantidad(T, N1), N is N1 + 1.
