#32. Escriba una función que tome una lista y elimine las repeticiones adyacentes de sus elementos.
# 32. Eliminar las repeticiones adyacentes de una lista.
defmodule Adyacentes do
  def comprimir([]) do
    []
  end

  def comprimir([x]) do
    [x]
  end

  def comprimir([x, y | resto]) do
    cond do
      x == y -> comprimir([y | resto])
      true -> [x | comprimir([y | resto])]
    end
  end
end

IO.inspect(Adyacentes.comprimir([1, 1, 2, 2, 2, 3, 1, 1]))   # => [1, 2, 3, 1]
IO.inspect(Adyacentes.comprimir([5, 5, 5]))                  # => [5]
IO.inspect(Adyacentes.comprimir([1, 2, 3]))                  # => [1, 2, 3]
IO.inspect(Adyacentes.comprimir([]))                         # => []
