
% 31. Intercalar dos listas ordenadas
% ?- intercalar([1, 3, 5], [2, 4, 6], R).   % R = [1, 2, 3, 4, 5, 6]
intercalar([], B, B).
intercalar([H|T], [], [H|T]).
intercalar([X|TX], [Y|TY], [X|R]) :- X =< Y, intercalar(TX, [Y|TY], R).
intercalar([X|TX], [Y|TY], [Y|R]) :- X > Y, intercalar([X|TX], TY, R).
