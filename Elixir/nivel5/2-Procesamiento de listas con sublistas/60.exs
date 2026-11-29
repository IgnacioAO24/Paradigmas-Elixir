# 60. Escriba una función que tome como entrada una lista L y un elemento N, y determine la “Profundidad” de la primera
# ocurrencia del elemento en la lista. Si el número no existe, su profundidad es 0; si está en el primer nivel es 1, y así
# sucesivamente.
# Ej: L = ( 3 (5 6) ( (5) (7 3) ) ), N=7, Profundidad de N en L = 3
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
