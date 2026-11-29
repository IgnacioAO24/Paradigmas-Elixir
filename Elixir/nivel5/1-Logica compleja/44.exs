# 44. Escriba una función que dada una lista de números y un número N, devuelva la lista resultante de eliminar los N
# números más cercanos al promedio de la lista de entrada.
# Ej: si la lista es (1 6 34 2 3 55 4 1 12) y N = 5, el promedio es 13.1,
# por lo cual se deberán eliminar los números 12, 6, 4, 3 y 2, y el resultado será (1 34 55 1).
defmodule Cercanos do
  def eliminar_cercanos(lista, n) do
    p = Enum.sum(lista) / length(lista)
    ordenados = Enum.sort(lista, fn a, b -> abs(a - p) <= abs(b - p) end)
    a_quitar = Enum.take(ordenados, n)
    Enum.reduce(a_quitar, lista, fn x, acc -> Util.quitar_uno(acc, x) end)
  end
end

IO.inspect(Cercanos.eliminar_cercanos([1, 6, 34, 2, 3, 55, 4, 1, 12], 5))   # => [1, 34, 55, 1]
