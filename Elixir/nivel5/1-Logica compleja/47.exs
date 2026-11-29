# 47. Escriba una función que tome como entradas una lista L y un número N, y devuelve los N elementos del centro de L.
# Observación: si la cantidad de elementos de L es un número par, se considera que el número N ingresado también
# será par, y viceversa.
# Ej: para L = (3 2 4 7 11 2 3 4) y N = 4, el resultado será (4 7 11 2)
# 47. Los N elementos del centro
defmodule Centro do
  def centro(lista, n) do
    k = div(length(lista) - n, 2)
    Enum.take(Util.quitar(lista, k), n)
  end
end

IO.inspect(Centro.centro([3, 2, 4, 7, 11, 2, 3, 4], 4))   # => [4, 7, 11, 2]
IO.inspect(Centro.centro([1, 2, 3, 4, 5], 3))             # => [2, 3, 4]
