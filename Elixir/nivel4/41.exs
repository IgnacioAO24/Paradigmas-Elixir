# 41. Defina una función llamada “Select” que devuelva la lista de elementos que cumplen con una determinada condición.
# 41. Lista de los elementos que cumplen una condición.
defmodule Seleccion do
  def select([], _f) do
    []
  end

  def select([hd | tl], f) do
    cond do
      f.(hd) -> [hd | select(tl, f)]
      true -> select(tl, f)
    end
  end
end

IO.inspect(Seleccion.select([1, 2, 3, 4, 5, 6], fn x -> rem(x, 2) == 0 end))   # => [2, 4, 6]
IO.inspect(Seleccion.select([1, 3], fn x -> x > 5 end))                        # => []
