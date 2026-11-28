# 43. Escriba una función llamada “intercalar-según” que tome dos listas y una función como entrada, y construya una
# nueva lista resultado de intercalar las dos primeras en el orden establecido por la función (es decir, que la función se
# aplica a los dos elementos que se comparan en cada momento para determinar cuál es el mayor).
# 43. Intercalar dos listas según el orden que define una función.
defmodule IntercalarSegun do
  def intercalar_segun([], b, _f) do
    b
  end

  def intercalar_segun(a, [], _f) do
    a
  end

  def intercalar_segun([x | tx] = a, [y | ty] = b, f) do
    cond do
      f.(x, y) -> [x | intercalar_segun(tx, b, f)]
      true -> [y | intercalar_segun(a, ty, f)]
    end
  end
end

IO.inspect(IntercalarSegun.intercalar_segun([1, 3, 5], [2, 4, 6], fn a, b -> a <= b end))   # => [1, 2, 3, 4, 5, 6]
IO.inspect(IntercalarSegun.intercalar_segun([5, 3, 1], [6, 4, 2], fn a, b -> a >= b end))   # => [6, 5, 4, 3, 2, 1]
IO.inspect(IntercalarSegun.intercalar_segun([], [1], fn a, b -> a <= b end))                # => [1]
