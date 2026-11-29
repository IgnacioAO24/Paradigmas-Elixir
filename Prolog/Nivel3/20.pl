# 20. Escriba una función que calcule los n primeros números primos y los devuelva en una lista.
defmodule Primos do
  def divisibles(n) do
    divisible(n, 1, 0)
  end

  def divisible(n, n, acc) do
    acc
  end

  def divisible(n, d, acc) do
    if rem(n, d) == 0 do
      divisible(n, d + 1, acc + d)
    else
      divisible(n, d + 1, acc)
    end
  end

  def primo(n) do
    divisibles(n) == 1
  end

  def n_primos(n) do
    primos(1, n, [])
  end

  def primos(_candidato, 0, acc) do
    acc
  end

  def primos(candidato, faltan, acc) do
    if primo(candidato) do
      primos(candidato + 1, faltan - 1, [candidato | acc])
    else
      primos(candidato + 1, faltan, acc)
    end
  end
end

# => true
IO.inspect(Primos.primo(7))
# => false
IO.inspect(Primos.primo(9))
# => [7, 5, 3, 2] (por ahora, al revés)
IO.inspect(Primos.n_primos(4))
