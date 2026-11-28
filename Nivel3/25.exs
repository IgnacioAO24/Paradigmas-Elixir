# 25. Realice una función que sume dos números binarios, expresados a través de dos listas de {0,1}.
# 25. Sumar dos números binarios (listas de 0 y 1, bit más significativo primero).
defmodule SumaBinaria do
  def sumar(a, b) do
    sumar_rev(Enum.reverse(a), Enum.reverse(b), 0, [])
  end

  # sumar_rev(a, b, carry, acc): a y b van del bit menos significativo al más
  # significativo, carry es el "llevo", acc es el resultado armado hasta ahora
  def sumar_rev([], [], carry, acc) do
    cond do
      carry == 0 -> acc
      true -> [carry | acc]
    end
  end

  # si una lista se terminó antes, se completa con ceros
  def sumar_rev([], b, carry, acc) do
    sumar_rev([0], b, carry, acc)
  end

  def sumar_rev(a, [], carry, acc) do
    sumar_rev(a, [0], carry, acc)
  end

  def sumar_rev([x | tx], [y | ty], carry, acc) do
    s = x + y + carry
    sumar_rev(tx, ty, div(s, 2), [rem(s, 2) | acc])
  end
end

IO.inspect(SumaBinaria.sumar([1, 1], [1]))              # => [1, 0, 0]       (3 + 1 = 4)
IO.inspect(SumaBinaria.sumar([1, 0, 1, 1], [1, 1]))     # => [1, 1, 1, 0]    (11 + 3 = 14)
IO.inspect(SumaBinaria.sumar([0], [0]))                 # => [0]
IO.inspect(SumaBinaria.sumar([1, 1, 1], [1, 1, 1]))     # => [1, 1, 1, 0]    (7 + 7 = 14)
