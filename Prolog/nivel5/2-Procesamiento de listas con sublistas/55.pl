# 55. Escriba una función que, dadas dos listas numéricas determine si todos los elementos de la primera se encuentran
# dentro del rango de números de la segunda. Considere que esta última puede contener sublistas
# 55. ¿Todos los de a están dentro del rango [mínimo, máximo] de b? (b con sublistas)
defmodule EnRango do
  def en_rango(a, b) do
    plana = Util.aplanar(b)
    mn = Util.minimo(plana)
    mx = Util.maximo(plana)
    Enum.all?(a, fn x -> x >= mn and x <= mx end)
  end
end

IO.inspect(EnRango.en_rango([3, 5], [1, [2, 8], 4]))   # => true
IO.inspect(EnRango.en_rango([3, 9], [1, [2, 8], 4]))   # => false
