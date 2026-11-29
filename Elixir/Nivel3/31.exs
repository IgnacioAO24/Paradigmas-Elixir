# 31. Escriba una función llamada “intercalar” que intercale dos listas ordenadas manteniendo el orden definido por las
# mismas
# 31. Intercalar dos listas ordenadas manteniendo el orden.
defmodule Intercalar do
  def intercalar([], b) do
    b
  end

  def intercalar(a, []) do
    a
  end

  def intercalar([x | tx] = a, [y | ty] = b) do
    cond do
      x <= y -> [x | intercalar(tx, b)]
      true -> [y | intercalar(a, ty)]
    end
  end
end

IO.inspect(Intercalar.intercalar([1, 3, 5], [2, 4, 6]))   # => [1, 2, 3, 4, 5, 6]
IO.inspect(Intercalar.intercalar([1, 1], [1]))            # => [1, 1, 1]
IO.inspect(Intercalar.intercalar([], [2, 3]))             # => [2, 3]
IO.inspect(Intercalar.intercalar([1, 2], [5, 6, 7]))      # => [1, 2, 5, 6, 7]
