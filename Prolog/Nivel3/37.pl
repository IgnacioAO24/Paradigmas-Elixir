
% 37. ¿La secuencia de la primera lista está dentro de la segunda?
% ?- contenida([2, 3], [1, 2, 3, 4]).   % true
contenida(A, B) :- secuencia(A, B), !.
