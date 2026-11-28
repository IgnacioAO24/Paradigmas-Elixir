# 71. Escriba una función (en Programación Funcional) o un predicado (en Programación Lógica) que tome como entrada
# una única lista M, que puede contener números y sublistas anidadas, y devuelva una lista R tal que cada elemento de
# R sea el promedio de los valores numéricos que aparecen en el mismo nivel de anidamiento de M. Para calcular el
# promedio de un nivel, deben considerarse todos los valores numéricos de ese nivel, independientemente de a qué
# sublista pertenezcan. Si en un determinado nivel no hay valores numéricos, ese nivel no debe incluirse en la lista
# resultante. El orden de los promedios en R debe respetar el orden creciente de los niveles. Ejemplo: M = [2, [3, 2, 2],
# 4, [2, [2, 3], 6], 3, [4, 4]] Resultado: [3.0, 3.29, 2.5] (ya que M tiene 3 niveles)
# 71. Promedio de los valores de cada nivel de anidamiento
defmodule PromedioNiveles do
  def promedios(m) do
    niveles = Enum.reject(RepetidosPorNivel.niveles(m), fn n -> n == [] end)
    Enum.map(niveles, fn n -> redondear(Enum.sum(n) / length(n)) end)
  end

  def redondear(x), do: round(x * 100) / 100
end

IO.inspect(PromedioNiveles.promedios([2, [3, 2, 2], 4, [2, [2, 3], 6], 3, [4, 4]]))   # => [3.0, 3.29, 2.5]
