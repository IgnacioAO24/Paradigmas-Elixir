# 70. Escriba una función (en Funcional) o un predicado (en Lógica) que tome como entrada una lista L sin sublistas y
# devuelva una lista R que contenga únicamente aquellos elementos de L que están estrictamente entre sus vecinos
# inmediatos, es decir, que sean mayores que el elemento anterior y menores que el siguiente, o menores que el
# anterior y mayores que el siguiente. No deben considerarse el primer ni el último elemento de la lista. Ejemplo: L =
# [5, 3, 4, 2, 1, 3, 2, 4] Resultado: [3, 4, 2, 3].
# 70. Elementos (sin contar primero ni último) estrictamente entre sus vecinos
defmodule EntreVecinos do
  def entre([a, b, c | resto]) do
    cond do
      (a < b and b < c) or (a > b and b > c) -> [b | entre([b, c | resto])]
      true -> entre([b, c | resto])
    end
  end

  def entre(_lista), do: []
end

IO.inspect(EntreVecinos.entre([5, 3, 4, 2, 1, 3, 2, 4]))   # => [2]  (el ejemplo de la guía dice [3, 4, 2, 3]; ver nota)
IO.inspect(EntreVecinos.entre([1, 2, 3, 4]))               # => [2, 3]
