
% 59. ¿Todos los elementos de A están en B? (B con sublistas)
% ?- incluidos([1, 4], [[1, 2], [3, [4]]]).   % true
incluidos(A, B) :- aplanar(A, FA), aplanar(B, FB), todos_existen(FA, FB).

todos_existen([], _).
todos_existen([H|T], B) :- existe(B, H), todos_existen(T, B).
