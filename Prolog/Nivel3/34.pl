% 34. L3(i) = L1(i) * (L2(1) + ... + L2(N))
% ?- listas_producto([1, 2, 3], [4, 5], R).   % R = [9, 18, 27]
listas_producto(L1, L2, L3) :- sumatoria(L2, S), multiplicar_por(L1, S, L3).

multiplicar_por([], _, []).
multiplicar_por([X|T], S, [Y|R]) :- Y is X * S, multiplicar_por(T, S, R).
