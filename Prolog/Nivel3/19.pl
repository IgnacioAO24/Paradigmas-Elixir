% 19. i-ésimo número perfecto
% ?- i_esimo_perfecto(2, P).   % P = 28
suma_divisores(N, S) :- sumar(N, 1, 0, S).

% sumar(N, D, Acc, S): D es el posible divisor, Acc la suma acumulada
sumar(N, N, Acc, Acc).
sumar(N, D, Acc, S) :-
    D < N,
    ( N mod D =:= 0 -> Acc1 is Acc + D ; Acc1 = Acc ),
    D1 is D + 1,
    sumar(N, D1, Acc1, S).

perfecto(N) :- suma_divisores(N, S), S =:= N.

i_esimo_perfecto(I, P) :- buscar_perfecto(1, I, P).

% buscar_perfecto(Candidato, Faltan, P)
buscar_perfecto(C, F, P) :-
    C1 is C + 1,
    ( perfecto(C)
    -> ( F =:= 1 -> P = C ; F1 is F - 1, buscar_perfecto(C1, F1, P) )
    ;  buscar_perfecto(C1, F, P)
    ).

