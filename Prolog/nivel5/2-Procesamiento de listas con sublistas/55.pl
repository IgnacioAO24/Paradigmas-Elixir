% 55. ¿Todos los de A están en el rango [mínimo, máximo] de B? (B con sublistas)
% ?- en_rango([3, 5], [1, [2, 8], 4]).   % true
en_rango(A, B) :-
    aplanar(B, P), minimo(P, Mn), maximo(P, Mx),
    todos_en_rango(A, Mn, Mx).

todos_en_rango([], _, _).
todos_en_rango([H|T], Mn, Mx) :- H >= Mn, H =< Mx, todos_en_rango(T, Mn, Mx).
