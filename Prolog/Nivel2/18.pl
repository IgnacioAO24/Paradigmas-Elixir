% 18. 3-upla (promedio, máximo, mínimo)
% ?- resumen([4, 8, 6, 2], R).   % R = tupla(5, 8, 2)
resumen(L, tupla(P, Mx, Mn)) :- media(L, P), maximo(L, Mx), minimo(L, Mn).
