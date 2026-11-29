# 29. Defina una función que tome como entrada una lista de números entre el 1 y el 3, y devuelva un par ordenado con el
# número que mayor cantidad de veces aparece en la lista original y su frecuencia
# 29. Par {numero, frecuencia} del valor (1 a 3) que más aparece.
defmodule Frecuente do
  def frecuente(lista) do
    c1 = Enum.count(lista, fn x -> x == 1 end)
    c2 = Enum.count(lista, fn x -> x == 2 end)
    c3 = Enum.count(lista, fn x -> x == 3 end)

    cond do
      c1 >= c2 and c1 >= c3 -> {1, c1}
      c2 >= c3 -> {2, c2}
      true -> {3, c3}
    end
  end
end

IO.inspect(Frecuente.frecuente([1, 2, 2, 3, 3, 3]))   # => {3, 3}
IO.inspect(Frecuente.frecuente([1, 1, 2]))            # => {1, 2}
IO.inspect(Frecuente.frecuente([2, 3, 2, 3]))         # => {2, 2}
