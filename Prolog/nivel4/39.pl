# 39. Escriba una función llamada "Cantidad-de" que toma como argumentos una lista y una condición (función), y
# devuelve la cantidad de elementos de la lista que cumplen con dicha condición.
# 39. Cantidad de elementos que cumplen una condición.
defmodule Contar do
  def cantidad_de([], _f) do
    0
  end

  def cantidad_de([hd | tl], f) do
    cond do
      f.(hd) -> 1 + cantidad_de(tl, f)
      true -> cantidad_de(tl, f)
    end
  end
end

IO.inspect(Contar.cantidad_de([1, 2, 3, 4, 5, 6], fn x -> rem(x, 2) == 0 end))   # => 3
IO.inspect(Contar.cantidad_de([1, 2, 3], fn x -> x > 10 end))                    # => 0
IO.inspect(Contar.cantidad_de([], fn x -> x > 0 end))                            # => 0
