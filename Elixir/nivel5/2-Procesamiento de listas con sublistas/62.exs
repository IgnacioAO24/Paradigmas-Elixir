# 62. Escriba una función que determine en qué nivel se encuentra la primera ocurrencia de un número N dentro de una
# lista con sublistas. Si el elemento no está, devolver 0.
# Ej: si la lista es ( (3 9) 34 ( 6 (2 8) ( (4) 12 ) ) 1 ) y N = 2, el resultado es 3 (tercer nivel de profundidad).
# 60 y 62. Profundidad (nivel) de la primera ocurrencia de n. 0 si no está.
defmodule Profundidad do
  def profundidad(lista, n), do: buscar(lista, n, 1)

  def buscar([], _n, _nivel), do: 0

  def buscar([hd | tl], n, nivel) do
    r =
      cond do
        is_list(hd) -> buscar(hd, n, nivel + 1)
        hd == n -> nivel
        true -> 0
      end

    cond do
      r != 0 -> r
      true -> buscar(tl, n, nivel)
    end
  end
end

IO.inspect(Profundidad.profundidad([3, [5, 6], [[5], [7, 3]]], 7))                  # => 3
IO.inspect(Profundidad.profundidad([[3, 9], 34, [6, [2, 8], [[4], 12]], 1], 2))     # => 3
IO.inspect(Profundidad.profundidad([1, 2, 3], 9))                                   # => 0
