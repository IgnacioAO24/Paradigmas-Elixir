# 52. Escriba una función que determine la cantidad de listas que contiene una lista con sublistas (incluyendo la principal).
# 52. Cantidad de listas (incluida la principal)
defmodule CantListas do
  def cantidad(x) when is_list(x), do: 1 + en_elementos(x)
  def cantidad(_x), do: 0

  def en_elementos([]), do: 0
  def en_elementos([hd | tl]), do: cantidad(hd) + en_elementos(tl)
end

IO.inspect(CantListas.cantidad([1, [2, 3], [[4]]]))   # => 4
IO.inspect(CantListas.cantidad([]))                   # => 1
