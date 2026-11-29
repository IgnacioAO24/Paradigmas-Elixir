
% 27. Palíndromo
% ?- palindromo([1, 2, 3, 2, 1]).   % true
palindromo(L) :- invertir(L, L).
