#33. Escriba una función que tome un número y una lista conteniendo los coeficientes de un polinomio y devuelva el
#resultado del mismo reemplazando el número por la variable:
# 33. Evaluar un polinomio en x. Coeficientes del mayor grado al menor.
defmodule Polinomio do
  def evaluar(x, coeficientes) do
    horner(x, coeficientes, 0)
  end

  def horner(_x, [], acc) do
    acc
  end

  def horner(x, [hd | tl], acc) do
    horner(x, tl, acc * x + hd)
  end
end

IO.inspect(Polinomio.evaluar(2, [2, 3, 1]))      # => 15  (2x^2 + 3x + 1)
IO.inspect(Polinomio.evaluar(3, [1, 0, 0, 5]))   # => 32  (x^3 + 5)
IO.inspect(Polinomio.evaluar(10, [7]))           # => 7
