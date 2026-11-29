# 30. Realice un programa que, dado un número N, calcule el mayor valor de la serie de Fibonacci que sea menor que N. La
# serie está dada por: 0, 1, 1, 2, 3, 5, 8, 13, ... ; donde los primeros números son 0 y 1, y los demás se calculan como
# la suma de los dos anteriores
defmodule Fibonacci do
  def mayor_menor(n) do
    cond do
      n <= 0 -> nil
      true -> buscar(n, 0, 1)
    end
  end

  # a y b son dos términos consecutivos de la serie
  def buscar(n, a, b) do
    cond do
      b >= n -> a
      true -> buscar(n, b, a + b)
    end
  end
end

IO.inspect(Fibonacci.mayor_menor(10))    # => 8
IO.inspect(Fibonacci.mayor_menor(100))   # => 89
IO.inspect(Fibonacci.mayor_menor(2))     # => 1
IO.inspect(Fibonacci.mayor_menor(1))     # => 0
IO.inspect(Fibonacci.mayor_menor(0))     # => nil
