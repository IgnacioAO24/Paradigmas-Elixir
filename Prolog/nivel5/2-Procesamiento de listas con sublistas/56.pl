% 56. Cantidad de elementos iguales entre dos listas (ambas con sublistas)
% ?- iguales([1, [2, 3], 4], [[3, 4], 5, [1]], N).   % N = 3
iguales(A, B, N) :- aplanar(A, FA), aplanar(B, FB), contar_en(FA, FB, N).

contar_en([], _, 0).
contar_en([H|T], B, N) :-
    contar_en(T, B, N1),
    ( existe(B, H) -> N is N1 + 1 ; N = N1 ).
