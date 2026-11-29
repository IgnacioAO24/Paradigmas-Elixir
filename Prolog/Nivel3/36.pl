# 36. Escriba una función que tome una lista como entrada y genere una nueva lista con la primera mitad de la lista original
# como segundo elemento y la segunda mitad como primer elemento.
# (x1, x2, x3, x4, x5, x6) --> ( (x4, x5, x6), (x1, x2, x3) ).
# 36. (x1..x6) --> [[x4, x5, x6], [x1, x2, x3]]
defmodule Mitades do
  def intercambiar(lista) do
    m = div(length(lista), 2)
    [quitar(lista, m), Enum.take(lista, m)]
  end

  # quitar(lista, k): lista sin sus primeros k elementos
  def quitar(lista, 0) do
    lista
  end

  def quitar([_hd | tl], k) do
    quitar(tl, k - 1)
  end
end

IO.inspect(Mitades.intercambiar([1, 2, 3, 4, 5, 6]))   # => [[4, 5, 6], [1, 2, 3]]
IO.inspect(Mitades.intercambiar([1, 2, 3, 4, 5]))      # => [[3, 4, 5], [1, 2]]
IO.inspect(Mitades.intercambiar([1, 2]))               # => [[2], [1]]
IO.inspect(Mitades.intercambiar([]))                   # => [[], []]
