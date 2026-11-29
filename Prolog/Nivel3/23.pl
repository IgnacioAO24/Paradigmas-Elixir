# 23. Devuelva la cantidad de números que contiene una lista.

defmodule Cantidad do
  def cantidad([]) do
    0
  end

  def cantidad([_hd | tl]) do
    1 + cantidad(tl)
  end
end

IO.inspect(Cantidad.cantidad([4, 8, 15]))   # => 3
IO.inspect(Cantidad.cantidad([]))           # => 0
