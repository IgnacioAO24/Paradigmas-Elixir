# 53. Escriba una función “Evaluar” que tome una expresión aritmética en notación prefijo, representada mediante una lista
# anidada, y devuelva su resultado. Solo se permiten los operadores +, - y *. Cada subexpresión contiene dos
# operandos. Por ejemplo, (Evaluar '(* (+ 4 6) 4)) debería devolver 40.
# 53. Evaluar una expresión prefija anidada. Operadores: :+, :-, :*
defmodule Evaluar do
  def evaluar(n) when not is_list(n), do: n

  def evaluar([op, a, b]) do
    x = evaluar(a)
    y = evaluar(b)

    cond do
      op == :+ -> x + y
      op == :- -> x - y
      op == :* -> x * y
    end
  end
end

IO.inspect(Evaluar.evaluar([:*, [:+, 4, 6], 4]))   # => 40
IO.inspect(Evaluar.evaluar([:-, 10, [:*, 2, 3]]))  # => 4
