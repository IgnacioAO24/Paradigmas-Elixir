# 63. Escriba una función que tome como entrada una lista L y devuelva otra lista, con todas las sublistas prefijos de L.
# Ej: (3 2 6 5) dará como resultado (() (3) (3 2) (3 2 6) (3 2 6 5)).
# 63. Todos los prefijos de una lista
defmodule Prefijos do
  def prefijos([]), do: [[]]
  def prefijos([hd | tl]), do: [[] | Enum.map(prefijos(tl), fn p -> [hd | p] end)]
end

IO.inspect(Prefijos.prefijos([3, 2, 6, 5]))   # => [[], [3], [3, 2], [3, 2, 6], [3, 2, 6, 5]]
