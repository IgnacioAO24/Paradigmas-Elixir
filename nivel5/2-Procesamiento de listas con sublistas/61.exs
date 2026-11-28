# 61. Escriba una función que tome como entrada un árbol binario y devuelva la lista resultado del recorrido del árbol en
# preorden.
# 61. Preorden de un árbol binario. Árbol = nil | {valor, izquierdo, derecho}
defmodule Arbol do
  def preorden(nil), do: []
  def preorden({v, izq, der}), do: [v | preorden(izq) ++ preorden(der)]
end

IO.inspect(Arbol.preorden({1, {2, {4, nil, nil}, nil}, {3, nil, {5, nil, nil}}}))   # => [1, 2, 4, 3, 5]
