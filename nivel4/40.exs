# 40. Defina una función que tome una lista de números y una condición (función) como parámetros y devuelva la
# sumatoria de los elementos que cumplen dicha condición.
# 40. Suma de los elementos que cumplen una condición.
defmodule SumaSi do
  def suma_si([], _f) do
    0
  end

  def suma_si([hd | tl], f) do
    cond do
      f.(hd) -> hd + suma_si(tl, f)
      true -> suma_si(tl, f)
    end
  end
end

IO.inspect(SumaSi.suma_si([1, 2, 3, 4, 5, 6], fn x -> rem(x, 2) == 0 end))   # => 12
IO.inspect(SumaSi.suma_si([5, 10, 15], fn x -> x > 7 end))                   # => 25
IO.inspect(SumaSi.suma_si([1, 3], fn x -> rem(x, 2) == 0 end))               # => 0
