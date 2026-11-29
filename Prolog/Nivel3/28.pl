% 28. Lista de {0,1} balanceada (0 abre, 1 cierra)
% ?- balanceada([0, 0, 1, 1, 0, 1]).   % true
balanceada(L) :- revisar_parentesis(L, 0).

revisar_parentesis([], 0).
revisar_parentesis([0|T], A) :- A1 is A + 1, revisar_parentesis(T, A1).
revisar_parentesis([1|T], A) :- A > 0, A1 is A - 1, revisar_parentesis(T, A1).
