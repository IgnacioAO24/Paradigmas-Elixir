
% 9. Existe: ¿el objeto está en la lista?
% ?- existe([1, 2, 3], 2).   % true
existe([H|T], X) :- ( H == X -> true ; existe(T, X) ).
