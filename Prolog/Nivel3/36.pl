% 36. Intercambiar las mitades: (x1..x6) -> ((x4 x5 x6) (x1 x2 x3))
% ?- mitades([1, 2, 3, 4, 5, 6], R).   % R = [[4, 5, 6], [1, 2, 3]]
mitades(L, [Segunda, Primera]) :-
    cantidad(L, N), M is N // 2,
    tomar(M, L, Primera),
    quitar(L, M, Segunda).
