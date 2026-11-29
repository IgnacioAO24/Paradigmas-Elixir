# 67. Escriba una función que dada una lista de la forma ((código valor1 valor2...) (código valor1 valor2... ) ... (código
# valor1 valor2...)), una todas las sublistas que poseen el mismo código en una sola sublista que aparezca como un
# elemento de la lista resultante. Cada sublista tanto de la lista original como de la resultante, poseerá como primer
# elemento el código, y luego al menos un valor.
# Ej: ((2 35 3 2) (1 4 3) (2 5 5) (2 1) (1 6)) dará como resultado ((2 35 3 2 5 5 1) (1 4 3 6)).
# 67. Unir las sublistas que tienen el mismo código (primer elemento)
defmodule Unir do
  def unir([]), do: []

  def unir([[codigo | valores] | resto]) do
    mismos = Enum.filter(resto, fn [c | _] -> c == codigo end)
    otros = Enum.reject(resto, fn [c | _] -> c == codigo end)
    extra = Enum.concat(Enum.map(mismos, fn [_ | v] -> v end))
    [[codigo | valores ++ extra] | unir(otros)]
  end
end

IO.inspect(Unir.unir([[2, 35, 3, 2], [1, 4, 3], [2, 5, 5], [2, 1], [1, 6]]))
# => [[2, 35, 3, 2, 5, 5, 1], [1, 4, 3, 6]]
