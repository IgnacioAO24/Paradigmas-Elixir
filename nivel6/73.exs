# 73. Defina funciones para manejar Alumnos (implementados sobre listas), con los atributos: Código de Alumno, Carrera,
# Año Ingreso y Código de Persona, y Cursadas, con código de alumno, código de materia, su estado (en curso,
# promocionada, regularizada pendiente, regularizada aprobada, desaprobada y libre) y la fecha y valor de la última
# nota. Luego defina funciones que calculen:
# - cantidadMateriasPromocionadas(listaCursadas, codigoAlumno).
# - promedio(listaCursadas, codigoAlumno).
# - nombreAlumnoMejorPromedio(listaCursadas,listaAlumnos).
# 73. Alumnos y cursadas sobre listas.
#   alumno  = {cod_alumno, nombre, carrera, anio_ingreso, cod_persona}
#   cursada = {cod_alumno, cod_materia, estado, fecha, nota}   (nota = nil si no tiene)
#   estados: :en_curso, :promocionada, :regularizada_pendiente,
#            :regularizada_aprobada, :desaprobada, :libre
defmodule Alumnos do
  def agregar(lista, elemento), do: lista ++ [elemento]

  def buscar_alumno([], _cod), do: nil
  def buscar_alumno([{cod, _n, _c, _a, _p} = alumno | _tl], cod), do: alumno
  def buscar_alumno([_hd | tl], cod), do: buscar_alumno(tl, cod)

  def cantidad_materias_promocionadas(cursadas, cod) do
    Enum.count(cursadas, fn {a, _m, estado, _f, _nota} -> a == cod and estado == :promocionada end)
  end

  # promedio de las notas de las cursadas del alumno que tienen nota
  def promedio(cursadas, cod) do
    notas =
      cursadas
      |> Enum.filter(fn {a, _m, _e, _f, nota} -> a == cod and nota != nil end)
      |> Enum.map(fn {_a, _m, _e, _f, nota} -> nota end)

    cond do
      notas == [] -> 0.0
      true -> Enum.sum(notas) / length(notas)
    end
  end

  def nombre_alumno_mejor_promedio(cursadas, alumnos) do
    {_prom, nombre} =
      Enum.reduce(alumnos, {-1, nil}, fn {cod, nombre, _c, _a, _p}, {mejor, mejor_nombre} ->
        p = promedio(cursadas, cod)

        cond do
          p > mejor -> {p, nombre}
          true -> {mejor, mejor_nombre}
        end
      end)

    nombre
  end
end

alumnos = [
  {1, "Ana", "Sistemas", 2024, 100},
  {2, "Luis", "Sistemas", 2023, 101}
]

cursadas = [
  {1, :paradigmas, :promocionada, "2026-06-10", 9},
  {1, :algoritmos, :regularizada_aprobada, "2026-07-02", 7},
  {1, :fisica, :en_curso, "2026-08-01", nil},
  {2, :paradigmas, :promocionada, "2026-06-10", 10},
  {2, :algoritmos, :desaprobada, "2026-07-02", 3}
]

IO.inspect(Alumnos.cantidad_materias_promocionadas(cursadas, 1))   # => 1
IO.inspect(Alumnos.promedio(cursadas, 1))                          # => 8.0
IO.inspect(Alumnos.promedio(cursadas, 2))                          # => 6.5
IO.inspect(Alumnos.nombre_alumno_mejor_promedio(cursadas, alumnos))   # => "Ana"
