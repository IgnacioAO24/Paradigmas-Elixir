# 57. Escriba una función que calcule la cantidad de números que tiene una lista (considerando que puede haber números
# en sublistas de la lista principal)
# 57. Cantidad de números de una lista con sublistas
defmodule CantNumeros do
  def cantidad(lista), do: length(Util.aplanar(lista))
end

IO.inspect(CantNumeros.cantidad([1, [2, 3], [[4]], 5]))   # => 5
