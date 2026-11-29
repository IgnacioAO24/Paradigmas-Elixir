# 27. Escriba una función llamada “Palíndromo” que indique si una lista es Palíndromo (capicúa).
# 27. Indicar si una lista es palíndromo (capicúa).
defmodule Palindromo do
  def palindromo(lista) do
    lista == Enum.reverse(lista)
  end
end

IO.inspect(Palindromo.palindromo([1, 2, 3, 2, 1]))   # => true
IO.inspect(Palindromo.palindromo([1, 2, 3]))         # => false
IO.inspect(Palindromo.palindromo([7]))               # => true
IO.inspect(Palindromo.palindromo([]))                # => true
IO.inspect(Palindromo.palindromo([1, 2, 2, 1]))      # => true
