# 72. Simule una máquina de Turing sumadora, teniendo como entrada una lista que represente la cinta en donde se
# encuentran los dos números a sumar, codificados.
# 72. Máquina de Turing sumadora.
# Cinta: números en unario separados por un 0:  1^a 0 1^b   (ej. 2 + 3 = [1,1,0,1,1,1])
# Programa:
#   q0: recorre el primer número; al llegar al 0 lo cambia por 1 y pasa a q1
#   q1: recorre el segundo número hasta el blanco (0), retrocede y pasa a q2
#   q2: borra el último 1 y se detiene (:alto)
# Resultado: la cantidad de 1 que quedan en la cinta es a + b.
defmodule Turing do
  # transicion(estado, simbolo_leido) -> {simbolo_a_escribir, movimiento, nuevo_estado}
  def transicion(:q0, 1), do: {1, :der, :q0}
  def transicion(:q0, 0), do: {1, :der, :q1}
  def transicion(:q1, 1), do: {1, :der, :q1}
  def transicion(:q1, 0), do: {0, :izq, :q2}
  def transicion(:q2, 1), do: {0, :izq, :alto}

  # la cinta se representa como: izq (reversa) + celda actual + der
  def ejecutar(:alto, izq, actual, der), do: Enum.reverse(izq) ++ [actual | der]

  def ejecutar(estado, izq, actual, der) do
    {escribir, mov, nuevo} = transicion(estado, actual)
    mover(nuevo, izq, escribir, der, mov)
  end

  # fuera de la cinta se lee 0 (blanco)
  def mover(estado, izq, s, [], :der), do: ejecutar(estado, [s | izq], 0, [])
  def mover(estado, izq, s, [d | resto], :der), do: ejecutar(estado, [s | izq], d, resto)
  def mover(estado, [], s, der, :izq), do: ejecutar(estado, [], 0, [s | der])
  def mover(estado, [i | resto], s, der, :izq), do: ejecutar(estado, resto, i, [s | der])

  def unos(0), do: []
  def unos(n), do: [1 | unos(n - 1)]

  def cinta(a, b), do: unos(a) ++ [0] ++ unos(b)

  def correr([hd | tl]), do: ejecutar(:q0, [], hd, tl)

  # suma a + b usando la máquina
  def sumar(a, b) do
    resultado = correr(cinta(a, b))
    Enum.count(resultado, fn x -> x == 1 end)
  end
end

IO.inspect(Turing.correr(Turing.cinta(2, 3)))   # => [1, 1, 1, 1, 1, 0, 0]
IO.inspect(Turing.sumar(2, 3))                  # => 5
IO.inspect(Turing.sumar(0, 4))                  # => 4
IO.inspect(Turing.sumar(3, 0))                  # => 3
IO.inspect(Turing.sumar(0, 0))                  # => 0
