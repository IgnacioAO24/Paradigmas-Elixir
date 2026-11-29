# 37. Escriba una función que tome dos listas y determine si la secuencia de elementos de la primera se encuentra dentro
# de la segunda
# 37. ¿La secuencia de la primera lista aparece (seguida) dentro de la segunda?
defmodule Secuencia do
  def contenida([], _b) do
    true
  end

  def contenida(_a, []) do
    false
  end

  def contenida(a, [_hd | tl] = b) do
    cond do
      prefijo(a, b) -> true
      true -> contenida(a, tl)
    end
  end

  # prefijo(a, b): ¿b empieza con los elementos de a?
  def prefijo([], _b) do
    true
  end

  def prefijo([x | ta], [x | tb]) do
    prefijo(ta, tb)
  end

  def prefijo(_a, _b) do
    false
  end
end

IO.inspect(Secuencia.contenida([2, 3], [1, 2, 3, 4]))   # => true
IO.inspect(Secuencia.contenida([2, 4], [1, 2, 3, 4]))   # => false
IO.inspect(Secuencia.contenida([], [1, 2]))             # => true
IO.inspect(Secuencia.contenida([1], []))                # => false
