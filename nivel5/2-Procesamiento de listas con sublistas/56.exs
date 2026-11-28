# 56. Escriba una función que, dadas dos listas determine cuantos elementos iguales tienen. Ambas listas pueden contener
# sublistas.

# 56. Cantidad de elementos iguales entre dos listas (ambas con sublistas)
defmodule Iguales do
  def cantidad(a, b) do
    plana_b = Util.aplanar(b)
    Enum.count(Util.aplanar(a), fn x -> Enum.member?(plana_b, x) end)
  end
end

IO.inspect(Iguales.cantidad([1, [2, 3], 4], [[3, 4], 5, [1]]))   # => 3
