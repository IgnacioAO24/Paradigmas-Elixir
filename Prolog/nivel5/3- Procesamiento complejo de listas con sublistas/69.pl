# 69. Escriba una función (en Funcional) o un predicado (en Lógica) que tome como entrada una lista M con cualquier nivel
# de anidamiento y devuelva una lista R. Cada elemento de R será una sublista que contenga los valores numéricos del
# nivel correspondiente que aparecen más de una vez en dicho nivel. Uniformidad de Nivel: Se deben recolectar todos
# los números de un mismo nivel de profundidad, ignorando las fronteras de las sublistas internas. Representación del
# Vacío: Si en un nivel no existen números repetidos, ese nivel debe representarse con una lista vacía [] en el resultado.
# Unicidad: En cada sublista de R, los números repetidos deben aparecer una sola vez. Orden: La lista R debe mantener
# el orden correlativo de los niveles (Nivel 1, Nivel 2, etc.). Ejemplos:
# Entrada: M = [1, 2, [3, 1, 4], 1, [5, [6, 6], 3, 3], [4, 7]]
# Resultado: R = [[1], [3, 4], [6]] (En este caso no hay listas vacías porque todos los niveles tenían repetidos).
# Entrada con nivel sin repetidos: M = [1, 2, [3, 4], [5, [6, 6]]] Resultado: R = [[], [], [6]]
# 69. Por nivel de anidamiento, los números repetidos (sin duplicar)
defmodule RepetidosPorNivel do
  def repetidos_por_nivel(m), do: Enum.map(niveles(m), fn nivel -> repetidos(nivel) end)

  # lista de niveles: los números del nivel 1, del nivel 2, ...
  def niveles(l) do
    atomos = Enum.reject(l, fn x -> is_list(x) end)
    siguiente = Enum.concat(Enum.filter(l, fn x -> is_list(x) end))

    cond do
      siguiente == [] -> [atomos]
      true -> [atomos | niveles(siguiente)]
    end
  end

  def repetidos(lista) do
    unicos(Enum.filter(lista, fn x -> Enum.count(lista, fn y -> y == x end) > 1 end))
  end

  def unicos([]), do: []
  def unicos([hd | tl]), do: [hd | unicos(Enum.reject(tl, fn y -> y == hd end))]
end

IO.inspect(RepetidosPorNivel.repetidos_por_nivel([1, 2, [3, 1, 4], 1, [5, [6, 6], 3, 3], [4, 7]]))   # => [[1], [3, 4], [6]]
IO.inspect(RepetidosPorNivel.repetidos_por_nivel([1, 2, [3, 4], [5, [6, 6]]]))                       # => [[], [], [6]]
