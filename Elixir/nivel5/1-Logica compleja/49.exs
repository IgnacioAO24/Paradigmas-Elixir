# 49. Dada una lista de números y un número, escriba una función que divida a la lista en rangos de acuerdo al número
# ingresado.
# Ej: para (8 5 7 13 2 21 16) y 4 se forman cuatro rangos y se crea la lista ( (2 5) (7 8) (13 16) (21) ).
IO.inspect(Frecuencias.frecuencias([1, 2, 2, 3, 3, 3, 4]))   # => [{3, 3}, {2, 2}, {1, 1}, {4, 1}]
# 49. Dividir en N rangos de valores del mismo ancho
defmodule Rangos do
  def rangos(lista, n) do
    mn = Util.minimo(lista)
    mx = Util.maximo(lista)
    ancho = (mx - mn) / n
    armar(Enum.sort(lista), mn, ancho, n, 0)
  end

  def armar(_lista, _mn, _ancho, n, n), do: []

  def armar(lista, mn, ancho, n, i) do
    grupo = Enum.filter(lista, fn x -> indice(x, mn, ancho, n) == i end)
    [grupo | armar(lista, mn, ancho, n, i + 1)]
  end

  # a qué rango pertenece x (el máximo cae en el último)
  def indice(x, mn, ancho, n) do
    cond do
      ancho == 0 -> 0
      true -> min(trunc((x - mn) / ancho), n - 1)
    end
  end
end

IO.inspect(Rangos.rangos([8, 5, 7, 13, 2, 21, 16], 4))   # => [[2, 5], [7, 8], [13, 16], [21]]
