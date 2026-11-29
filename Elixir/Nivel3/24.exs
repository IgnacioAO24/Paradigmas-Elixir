# 24. Realice una función que transforme un binario, expresado a través de una lista de {0,1}, en decimal.
# 24. Transformar un binario (lista de 0 y 1) a decimal.
defmodule Transformacion do
  def decimal(lista) do
    convertir(lista, 0)
  end

  # convertir(resto, acc): acc es el valor decimal de los bits ya leídos
  def convertir([], acc) do
    acc
  end

  def convertir([hd | tl], acc) do
    convertir(tl, acc * 2 + hd)
  end
end

IO.inspect(Transformacion.decimal([1, 0, 1, 1]))   # => 11
IO.inspect(Transformacion.decimal([1, 0, 0, 0]))   # => 8
IO.inspect(Transformacion.decimal([0]))            # => 0
IO.inspect(Transformacion.decimal([]))             # => 0
