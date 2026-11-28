# 38. Escriba una función que tome como entrada tres listas y determine si la tercera se puede formar a partir de los
# elementos de las dos primeras.
# 38. ¿La tercera lista se puede formar con los elementos de las dos primeras?
defmodule Formar do
  def formable(l1, l2, l3) do
    usar(l3, l1 ++ l2)
  end

  # usar(l3, disponibles): cada elemento de l3 consume uno de los disponibles
  def usar([], _disponibles) do
    true
  end

  def usar([hd | tl], disponibles) do
    cond do
      Enum.member?(disponibles, hd) -> usar(tl, quitar_uno(disponibles, hd))
      true -> false
    end
  end

  # quitar_uno(lista, x): lista sin la primera aparición de x
  def quitar_uno([x | tl], x) do
    tl
  end

  def quitar_uno([hd | tl], x) do
    [hd | quitar_uno(tl, x)]
  end
end

IO.inspect(Formar.formable([1, 2], [3, 4], [4, 1, 3]))   # => true
IO.inspect(Formar.formable([1, 2], [3], [1, 1]))         # => false
IO.inspect(Formar.formable([1, 2], [2], [2, 2]))         # => true
IO.inspect(Formar.formable([1], [2], []))                # => true
