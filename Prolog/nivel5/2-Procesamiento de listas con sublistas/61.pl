% 61. Preorden de un árbol binario. Árbol = nil | arbol(Valor, Izq, Der)
% ?- preorden(arbol(1, arbol(2, arbol(4, nil, nil), nil), arbol(3, nil, arbol(5, nil, nil))), L).
%    % L = [1, 2, 4, 3, 5]
preorden(nil, []).
preorden(arbol(V, I, D), [V|R]) :-
    preorden(I, RI), preorden(D, RD),
    concatenar(RI, RD, R).
