% 73. Alumnos y cursadas sobre listas.
%   alumno(CodAlumno, Nombre, Carrera, AnioIngreso, CodPersona)
%   cursada(CodAlumno, CodMateria, Estado, Fecha, Nota)    (Nota = none si no tiene)
%   estados: en_curso, promocionada, regularizada_pendiente, regularizada_aprobada, desaprobada, libre
% ?- cantidad_materias_promocionadas(Cursadas, 1, N).
% ?- promedio(Cursadas, 1, P).
% ?- nombre_alumno_mejor_promedio(Cursadas, Alumnos, Nombre).

buscar_alumno([alumno(Cod, N, C, A, P)|_], Cod, alumno(Cod, N, C, A, P)).
buscar_alumno([alumno(C0, _, _, _, _)|T], Cod, R) :- C0 \== Cod, buscar_alumno(T, Cod, R).

cantidad_materias_promocionadas([], _, 0).
cantidad_materias_promocionadas([cursada(A, _, E, _, _)|T], Cod, N) :-
    cantidad_materias_promocionadas(T, Cod, N1),
    ( A == Cod, E == promocionada -> N is N1 + 1 ; N = N1 ).

% notas de las cursadas del alumno que tienen nota
notas_de([], _, []).
notas_de([cursada(A, _, _, _, Nota)|T], Cod, R) :-
    ( A == Cod, Nota \== none -> R = [Nota|R1] ; R = R1 ),
    notas_de(T, Cod, R1).

promedio(Cursadas, Cod, P) :-
    notas_de(Cursadas, Cod, Notas),
    ( Notas == [] -> P = 0.0 ; media(Notas, P) ).

nombre_alumno_mejor_promedio(Cursadas, Alumnos, Nombre) :-
    mejor_alumno(Alumnos, Cursadas, -1, none, Nombre).

mejor_alumno([], _, _, N, N).
mejor_alumno([alumno(Cod, Nom, _, _, _)|T], Cursadas, MP, MN, R) :-
    promedio(Cursadas, Cod, P),
    ( P > MP
    -> mejor_alumno(T, Cursadas, P, Nom, R)
    ;  mejor_alumno(T, Cursadas, MP, MN, R)
    ).