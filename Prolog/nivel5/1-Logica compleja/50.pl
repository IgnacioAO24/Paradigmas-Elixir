# 50. Escriba una función que determine si una lista es prefijo, postfijo, infijo o no cumple con ninguna de estas relaciones
# respecto a otra lista dada
# 50. ¿a es prefijo, postfijo, infijo de b, o ninguno?
defmodule Relacion do
  def relacion(a, b) do
    cond do
      Util.prefijo(a, b) -> :prefijo
      Util.prefijo(Enum.reverse(a), Enum.reverse(b)) -> :postfijo
      Util.infijo(a, b) -> :infijo
      true -> :ninguna
    end
  end
end

IO.inspect(Relacion.relacion([1, 2], [1, 2, 3, 4]))   # => :prefijo
IO.inspect(Relacion.relacion([3, 4], [1, 2, 3, 4]))   # => :postfijo
IO.inspect(Relacion.relacion([2, 3], [1, 2, 3, 4]))   # => :infijo
IO.inspect(Relacion.relacion([2, 4], [1, 2, 3, 4]))   # => :ninguna
