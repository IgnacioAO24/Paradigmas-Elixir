
% 8. Eliminar el i-ésimo elemento (desde 1)
% ?- eliminar_iesimo([10, 20, 30, 40], 2, R).   % R = [10, 30, 40]
eliminar_iesimo([_|T], 1, T).
eliminar_iesimo([H|T], I, [H|R]) :- I > 1, I1 is I - 1, eliminar_iesimo(T, I1, R).
