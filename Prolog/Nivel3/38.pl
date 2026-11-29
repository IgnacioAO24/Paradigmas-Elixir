
% 38. ¿La tercera se puede formar con los elementos de las dos primeras?
% ?- formable([1, 2], [3, 4], [4, 1, 3]).   % true
formable(L1, L2, L3) :- concatenar(L1, L2, Disp), usar_elementos(L3, Disp).

usar_elementos([], _).
usar_elementos([H|T], Disp) :- quitar_uno(Disp, H, Disp1), usar_elementos(T, Disp1).
