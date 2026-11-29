
% 7. i-ésimo elemento (desde 1)
% ?- iesimo([10, 20, 30, 40], 3, X).   % X = 30
iesimo([H|_], 1, H).
iesimo([_|T], I, X) :- I > 1, I1 is I - 1, iesimo(T, I1, X).
