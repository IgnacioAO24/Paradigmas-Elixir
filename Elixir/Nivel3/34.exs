# 34. Dadas dos listas de números defina una función devuelva una tercera, cuyos elementos sean resultado del siguiente
# cálculo:
# Parámetros: L1, L2 listas de números.
# Resultado: L3 lista de números
# L3(1) = L1(1)*L2(1) + L1(1)*L2(2) + ... + L1(1)*L2(N)
# L3(2) = L1(2)*L2(1) + L1(2)*L2(2) + ... + L1(2)*L2(N)
# . . . .
# L3(M) = L1(M)*L2(1) + L1(M)*L2(2) + ... + L1(M)*L2(N)
# 34. L3(i) = L1(i) * (L2(1) + L2(2) + ... + L2(N))
defmodule Listas do
  def calcular(l1, l2) do
    s = Enum.sum(l2)
    Enum.map(l1, fn x -> x * s end)
  end
end

IO.inspect(Listas.calcular([1, 2, 3], [4, 5]))   # => [9, 18, 27]
IO.inspect(Listas.calcular([2, 0], [1, 1, 1]))   # => [6, 0]
