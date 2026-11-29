# 26. Realice una función que transforme un entero decimal a binario, expresado como lista de {0,1}.
# 26. Transformar un entero decimal a binario (lista de 0 y 1).
defmodule Conversion do
  def binario(0) do
    [0]
  end

  def binario(n) do
    convertir(n, [])
  end

  # convertir(n, acc): acc es la lista de bits armada hasta ahora
  def convertir(0, acc) do
    acc
  end

  def convertir(n, acc) do
    convertir(div(n, 2), [rem(n, 2) | acc])
  end
end

IO.inspect(Conversion.binario(11))   # => [1, 0, 1, 1]
IO.inspect(Conversion.binario(8))    # => [1, 0, 0, 0]
IO.inspect(Conversion.binario(1))    # => [1]
IO.inspect(Conversion.binario(0))    # => [0]
