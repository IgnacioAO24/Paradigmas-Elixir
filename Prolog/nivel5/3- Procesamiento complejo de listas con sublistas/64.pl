# 64. Escriba una función que tome como entrada dos listas de números y devuelva la lista de las posiciones de los
# elementos de la primera, en la segunda (tomando solo la primer ocurrencia). Si el número buscado no existe en la
# segunda lista, en la lista resultante se pondrá 0. La segunda lista puede contener sublistas.
# Ej: L1=(3 6 4 8 7), L2=( 2 7 (5 3 10 (6 13( 11) 4 6) dará como resultado (4 6 9 0 2).
# 64. Posición (desde 1) de cada elemento de l1 en l2 (aplanada). 0 si no está.
defmodule Posiciones do
  def posiciones(l1, l2) do
    plana = Util.aplanar(l2)
    Enum.map(l1, fn x -> posicion(plana, x, 1) end)
  end

  def posicion([], _x, _i), do: 0
  def posicion([x | _tl], x, i), do: i
  def posicion([_hd | tl], x, i), do: posicion(tl, x, i + 1)
end

IO.inspect(Posiciones.posiciones([3, 6, 4, 8, 7], [2, 7, [5, 3, 10, [6, 13, [11], 4, 6]]]))   # => [4, 6, 9, 0, 2]
