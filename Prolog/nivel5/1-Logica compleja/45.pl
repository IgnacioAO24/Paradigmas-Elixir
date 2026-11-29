# 45. Realice una función que tome como parámetro una lista y devuelva otra lista con los elementos de la primera
# ordenados de menor a mayor, aplicando:
# a. Ordenamiento elemental de selección.
# b. Ordenamiento "burbujas" (intercalación).
# c. QuickSort.
# d. HeapSort.
defmodule Ordenar do
  # a. Selección: sacar el mínimo, ponerlo adelante, repetir con el resto
  def seleccion([]), do: []

  def seleccion(lista) do
    m = Util.minimo(lista)
    [m | seleccion(Util.quitar_uno(lista, m))]
  end

  # b. Burbuja: pasadas que intercambian vecinos desordenados hasta que no cambia nada
  def burbuja(lista) do
    nueva = pasada(lista)

    cond do
      nueva == lista -> lista
      true -> burbuja(nueva)
    end
  end

  def pasada([x, y | resto]) do
    cond do
      x > y -> [y | pasada([x | resto])]
      true -> [x | pasada([y | resto])]
    end
  end

  def pasada(lista), do: lista

  # c. QuickSort: pivote = cabeza
  def quicksort([]), do: []

  def quicksort([p | resto]) do
    menores = Enum.filter(resto, fn x -> x < p end)
    mayores = Enum.filter(resto, fn x -> x >= p end)
    quicksort(menores) ++ [p | quicksort(mayores)]
  end

  # d. HeapSort: heap (mínimo en la raíz) como árbol {valor, izq, der}
  def heapsort(lista) do
    heap = Enum.reduce(lista, nil, fn x, h -> mezclar({x, nil, nil}, h) end)
    extraer(heap)
  end

  def extraer(nil), do: []
  def extraer({v, i, d}), do: [v | extraer(mezclar(i, d))]

  def mezclar(nil, h), do: h
  def mezclar(h, nil), do: h

  def mezclar({v1, i1, d1} = h1, {v2, _i2, _d2} = h2) do
    cond do
      v1 <= v2 -> {v1, mezclar(d1, h2), i1}
      true -> mezclar(h2, h1)
    end
  end
end

IO.inspect(Ordenar.seleccion([5, 2, 9, 1, 5, 6]))   # => [1, 2, 5, 5, 6, 9]
IO.inspect(Ordenar.burbuja([5, 2, 9, 1, 5, 6]))     # => [1, 2, 5, 5, 6, 9]
IO.inspect(Ordenar.quicksort([5, 2, 9, 1, 5, 6]))   # => [1, 2, 5, 5, 6, 9]
IO.inspect(Ordenar.heapsort([5, 2, 9, 1, 5, 6]))    # => [1, 2, 5, 5, 6, 9]
IO.inspect(Ordenar.heapsort([]))
