# 59. Escriba una función que tome dos listas y determine si todos los elementos de la primera están también en la
# segunda. Considere que esta última puede contener sublistas.
# 59. ¿Todos los elementos de a están en b? (b con sublistas)
defmodule Incluidos do
  def incluidos(a, b) do
    plana = Util.aplanar(b)
    Enum.all?(Util.aplanar(a), fn x -> Enum.member?(plana, x) end)
  end
end

IO.inspect(Incluidos.incluidos([1, 4], [[1, 2], [3, [4]]]))   # => true
IO.inspect(Incluidos.incluidos([1, 9], [[1, 2], [3, [4]]]))   # => false
