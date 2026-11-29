
% 57. Cantidad de números de una lista con sublistas
% ?- cantidad_numeros([1, [2, 3], [[4]], 5], N).   % N = 5
cantidad_numeros(L, N) :- aplanar(L, P), cantidad(P, N).
