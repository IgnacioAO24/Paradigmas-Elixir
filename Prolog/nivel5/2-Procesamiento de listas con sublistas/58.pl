
% 58. Promedio incluyendo los elementos de las sublistas
% ?- promedio_sub([1, [2, 3], [[4]], 5], P).   % P = 3
promedio_sub(L, P) :- aplanar(L, F), media(F, P).
