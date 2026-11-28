# 58. Escriba una función Promedio, que devuelva la media aritmética de una lista, incluyendo en el mismo los elementos
# de posibles sublistas.
# 58. Promedio incluyendo los elementos de las sublistas
defmodule PromedioSub do
  def promedio(lista) do
    plana = Util.aplanar(lista)
    Enum.sum(plana) / length(plana)
  end
end

IO.inspect(PromedioSub.promedio([1, [2, 3], [[4]], 5]))   # => 3.0
