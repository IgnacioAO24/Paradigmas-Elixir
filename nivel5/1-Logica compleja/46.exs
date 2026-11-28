# 46. Escriba una función que tome una lista de números y un número N, y devuelva la lista resultado de eliminar los N
# números mayores de la lista de entrada.
# Ej: si la lista es (1 6 34 2 3 55 4 1 12) y N = 4, el resultado es (1 2 3 4 1).
# 46. Eliminar los N mayores (se conserva el orden)
defmodule EliminarMayores do
  def eliminar(lista, n) do
    mayores = Enum.take(Enum.sort(lista, fn a, b -> a >= b end), n)
    Enum.reduce(mayores, lista, fn x, acc -> Util.quitar_uno(acc, x) end)
  end
end

IO.inspect(EliminarMayores.eliminar([1, 6, 34, 2, 3, 55, 4, 1, 12], 4))   # => [1, 2, 3, 4, 1]
