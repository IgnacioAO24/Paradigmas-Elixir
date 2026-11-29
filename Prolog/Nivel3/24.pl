% 24. Binario (lista de 0 y 1) a decimal
% ?- binario_a_decimal([1, 0, 1, 1], D).   % D = 11
binario_a_decimal(L, D) :- convertir_bin(L, 0, D).
convertir_bin([], D, D).
convertir_bin([H|T], Acc, D) :- Acc1 is Acc * 2 + H, convertir_bin(T, Acc1, D).
