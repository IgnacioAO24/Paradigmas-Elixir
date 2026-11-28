# 42. Defina una función llamada “Map” o “Collect” que devuelva la lista de los resultados de aplicar una función que se
# pasa como parámetro a cada elemento de la lista de entrada
# 42. Aplicar una función a cada elemento de la lista.
defmodule Coleccion do
  def collect([], _f) do
    []
  end

  def collect([hd | tl], f) do
    [f.(hd) | collect(tl, f)]
  end
end

IO.inspect(Coleccion.collect([1, 2, 3], fn x -> x * x end))     # => [1, 4, 9]
IO.inspect(Coleccion.collect([1, 2, 3], fn x -> x + 10 end))    # => [11, 12, 13]
IO.inspect(Coleccion.collect([], fn x -> x end))                # => []
