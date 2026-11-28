# 35. Considere que cada conjunto se representa mediante una lista. Defina funciones para simular:
# a. Unión de conjuntos.
# b. Intersección de conjuntos.
# c. Diferencia de conjuntos.
# d. Diferencia simétrica de conjuntos
# 35. Conjuntos representados como listas (sin elementos repetidos).
defmodule Conjuntos do
  def union(a, b) do
    a ++ Enum.reject(b, fn x -> Enum.member?(a, x) end)
  end

  def interseccion(a, b) do
    Enum.filter(a, fn x -> Enum.member?(b, x) end)
  end

  def diferencia(a, b) do
    Enum.reject(a, fn x -> Enum.member?(b, x) end)
  end

  def diferencia_simetrica(a, b) do
    diferencia(a, b) ++ diferencia(b, a)
  end
end

IO.inspect(Conjuntos.union([1, 2, 3], [2, 3, 4]))                 # => [1, 2, 3, 4]
IO.inspect(Conjuntos.interseccion([1, 2, 3], [2, 3, 4]))          # => [2, 3]
IO.inspect(Conjuntos.diferencia([1, 2, 3], [2, 3, 4]))            # => [1]
IO.inspect(Conjuntos.diferencia_simetrica([1, 2, 3], [2, 3, 4]))  # => [1, 4]
