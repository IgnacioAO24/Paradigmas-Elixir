# 66. Escriba una función que tome como entrada una lista L -con sublistas- y un número N, y devuelva la lista de los N
# elementos de L más alejados del promedio.
# Ej: L=((2 4 10) 2 4 (9 (2 0) 7) 23 13), y N=3, el resultado será (23 0 13).
# 66. Los N elementos (de una lista con sublistas) más alejados del promedio
defmodule Alejados do
  def alejados(lista, n) do
    plana = Util.aplanar(lista)
    p = Enum.sum(plana) / length(plana)
    Enum.take(Enum.sort(plana, fn a, b -> abs(a - p) >= abs(b - p) end), n)
  end
end

IO.inspect(Alejados.alejados([[2, 4, 10], 2, 4, [9, [2, 0], 7], 23, 13], 3))   # => [23, 0, 13]
