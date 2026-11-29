% 47. Los N elementos del centro
% ?- centro([3, 2, 4, 7, 11, 2, 3, 4], 4, R).   % R = [4, 7, 11, 2]
centro(L, N, R) :-
    cantidad(L, Len), K is (Len - N) // 2,
    quitar(L, K, L1),
    tomar(N, L1, R).
