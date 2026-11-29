# 22. Escriba una función que calcule la Moda de una lista de números (el número que más se repite).
defmodule Moda do
  # cuenta cuántas veces aparece x en la lista
  def cuantas(lista, x) do
    Enum.count(lista, fn y -> y == x end)
  end

  # buscar(lista_completa, resto, mejor, mejor_cant)
  def buscar(_lista, [], mejor, _mejor_cant) do
    mejor
  end

  def buscar(lista, [hd | tl], mejor, mejor_cant) do
    c = cuantas(lista, hd)

    cond do
      c > mejor_cant -> buscar(lista, tl, hd, c)
      true -> buscar(lista, tl, mejor, mejor_cant)
    end
  end

  def moda(lista) do
    buscar(lista, lista, hd(lista), 0)
  end
end

IO.inspect(Moda.moda([1, 2, 2, 3, 3, 3]))   # => 3
IO.inspect(Moda.moda([5, 5, 1, 2]))         # => 5
IO.inspect(Moda.moda([7]))                  # => 7
IO.inspect(Moda.moda([1, 1, 2, 2]))         # => 1 (empate: se queda con el primero)
