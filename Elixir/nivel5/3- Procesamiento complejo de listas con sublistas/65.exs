# 65. Escriba una función que transforme una lista L con sublistas de distintos niveles, en una lista donde todas las sublistas
# de L se encuentran en el nivel 1.
# Ej: para (1 (2 3) ((4) 5 6 (7 8)) 9 (10 11)) debería devolver la lista ((1 9) (2 3) (5 6) (4) (7 8) (10 11)).
# 65. Dejar todas las sublistas en el nivel 1
defmodule Nivelar do
  def nivelar(lista), do: Enum.reject(listas(lista), fn s -> s == [] end)

  # [elementos propios de esta lista | sublistas de sus hijas, en orden]
  def listas(l) do
    atomos = Enum.reject(l, fn x -> is_list(x) end)
    hijas = Enum.filter(l, fn x -> is_list(x) end)
    [atomos | Enum.concat(Enum.map(hijas, fn h -> listas(h) end))]
  end
end

IO.inspect(Nivelar.nivelar([1, [2, 3], [[4], 5, 6, [7, 8]], 9, [10, 11]]))
# => [[1, 9], [2, 3], [5, 6], [4], [7, 8], [10, 11]]
