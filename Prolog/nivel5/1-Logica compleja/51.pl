# 51. Escriba una función que dada una lista de números L, devuelva la lista de todos los pares de números de L tales que
# el primer número sea divisor (distinto) del segundo.
# Ej: si la lista es (3 6 2 10 5), el resultado será ((3 6) (2 6) (2 10) (5 10)).
# 51. Pares {a, b} donde a es divisor (distinto) de b
defmodule Divisores do
  def pares(lista) do
    Enum.concat(
      Enum.map(lista, fn b ->
        divisores = Enum.filter(lista, fn a -> a != b and rem(b, a) == 0 end)
        Enum.map(divisores, fn a -> {a, b} end)
      end)
    )
  end
end

IO.inspect(Divisores.pares([3, 6, 2, 10, 5]))   # => [{3, 6}, {2, 6}, {2, 10}, {5, 10}]
