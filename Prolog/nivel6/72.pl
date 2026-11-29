% 72. Máquina de Turing sumadora.
% Cinta: números en unario separados por un 0:  1^a 0 1^b   (2 + 3 = [1,1,0,1,1,1])
%   q0: recorre el primer número; al llegar al 0 lo cambia por 1 y pasa a q1
%   q1: recorre el segundo número hasta el blanco (0), retrocede y pasa a q2
%   q2: borra el último 1 y se detiene (alto)
% La cantidad de 1 que quedan en la cinta es a + b.
% ?- suma_turing(2, 3, R).   % R = 5

% transicion(Estado, SimboloLeido, SimboloAEscribir, Movimiento, NuevoEstado)
transicion(q0, 1, 1, der, q0).
transicion(q0, 0, 1, der, q1).
transicion(q1, 1, 1, der, q1).
transicion(q1, 0, 0, izq, q2).
transicion(q2, 1, 0, izq, alto).

% ejecutar(Estado, Izq, Actual, Der, CintaFinal): Izq está en orden inverso
ejecutar(alto, Izq, Act, Der, Cinta) :-
    invertir(Izq, I), concatenar(I, [Act|Der], Cinta).
ejecutar(E, Izq, Act, Der, Cinta) :-
    E \== alto,
    transicion(E, Act, Esc, Mov, Nuevo),
    mover(Nuevo, Izq, Esc, Der, Mov, Cinta).

% fuera de la cinta se lee 0 (blanco)
mover(E, Izq, S, [], der, C) :- ejecutar(E, [S|Izq], 0, [], C).
mover(E, Izq, S, [D|R], der, C) :- ejecutar(E, [S|Izq], D, R, C).
mover(E, [], S, Der, izq, C) :- ejecutar(E, [], 0, [S|Der], C).
mover(E, [I|R], S, Der, izq, C) :- ejecutar(E, R, I, [S|Der], C).

unos(0, []).
unos(N, [1|R]) :- N > 0, N1 is N - 1, unos(N1, R).

cinta(A, B, C) :- unos(A, UA), unos(B, UB), concatenar(UA, [0|UB], C).

correr_turing([H|T], Resultado) :- ejecutar(q0, [], H, T, Resultado).

suma_turing(A, B, R) :-
    cinta(A, B, Cinta),
    correr_turing(Cinta, Resultado),
    cuantas(Resultado, 1, R).
