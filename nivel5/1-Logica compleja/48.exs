# 48. Escriba una función que tome una lista y devuelva una lista de pares (número frecuencia), ordenados de mayor a
# menor de acuerdo a esta última. La frecuencia correspondiente a cada número es la cantidad de veces que el número
# aparece en la lista
# 48. Lista de {numero, frecuencia} ordenada de mayor a menor frecuencia
defmodule Frecuencias do
  def frecuencias(lista) do
    Enum.sort(contar(lista), fn {_a, f1}, {_b, f2} -> f1 >= f2 end)
  end

  def contar([]), do: []

  def contar([hd | tl]) do
    f = 1 + Enum.count(tl, fn y -> y == hd end)
    [{hd, f} | contar(Enum.reject(tl, fn y -> y == hd end))]
  end
end
