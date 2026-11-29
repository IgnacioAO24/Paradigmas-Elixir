% 45. Ordenamientos
% a. Selección
% ?- ordenar_seleccion([5, 2, 9, 1, 5, 6], R).   % R = [1, 2, 5, 5, 6, 9]
ordenar_seleccion([], []).
ordenar_seleccion([H|T], [M|R]) :-
    minimo([H|T], M),
    quitar_uno([H|T], M, L1),
    ordenar_seleccion(L1, R).

% b. Burbuja
% ?- ordenar_burbuja([5, 2, 9, 1, 5, 6], R).
ordenar_burbuja(L, R) :-
    pasada(L, L1),
    ( L1 == L -> R = L ; ordenar_burbuja(L1, R) ).

pasada([], []).
pasada([X], [X]).
pasada([X, Y|T], R) :-
    ( X > Y
    -> pasada([X|T], R1), R = [Y|R1]
    ;  pasada([Y|T], R1), R = [X|R1]
    ).

% c. QuickSort
% ?- quicksort([5, 2, 9, 1, 5, 6], R).
quicksort([], []).
quicksort([P|T], R) :-
    particion(T, P, Menores, Mayores),
    quicksort(Menores, RM),
    quicksort(Mayores, RMa),
    concatenar(RM, [P|RMa], R).

particion([], _, [], []).
particion([H|T], P, M, Ma) :-
    ( H < P
    -> particion(T, P, M1, Ma), M = [H|M1]
    ;  particion(T, P, M, Ma1), Ma = [H|Ma1]
    ).

% d. HeapSort: heap (mínimo en la raíz) como árbol nil | h(Valor, Izq, Der)
% ?- heapsort([5, 2, 9, 1, 5, 6], R).
heapsort(L, R) :- construir_heap(L, H), extraer_heap(H, R).

construir_heap([], nil).
construir_heap([H|T], Heap) :- construir_heap(T, H0), mezclar(h(H, nil, nil), H0, Heap).

extraer_heap(nil, []).
extraer_heap(h(V, I, D), [V|R]) :- mezclar(I, D, H), extraer_heap(H, R).

mezclar(nil, H, H).
mezclar(h(V, I, D), nil, h(V, I, D)).
mezclar(h(V1, I1, D1), h(V2, I2, D2), R) :-
    ( V1 =< V2
    -> mezclar(D1, h(V2, I2, D2), M), R = h(V1, M, I1)
    ;  mezclar(h(V2, I2, D2), h(V1, I1, D1), R)
    ).
