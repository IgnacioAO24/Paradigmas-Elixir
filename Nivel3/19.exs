# 19. Escriba una función que calcule el i-ésimo número perfecto.
defmodule Perfecto do
  def suma_divisores(n) do
    sumar(n, 1, 0)
  end

  def sumar(n, n, acc) do
    acc
  end

  def sumar(n, d, acc) do
    if rem(n, d) == 0 do
      sumar(n, d + 1, acc + d)
    else
      sumar(n, d + 1, acc)
    end
  end

  def perfecto?(n) do
    suma_divisores(n) == n
  end

  def i_esimo(i) do
    buscar(1, i)
  end

  def buscar(candidato, 1) do
    if perfecto?(candidato) do
      candidato
    else
      buscar(candidato + 1, 1)
    end
  end

  def buscar(candidato, faltan) do
    if perfecto?(candidato) do
      buscar(candidato + 1, faltan - 1)
    else
      buscar(candidato + 1, faltan)
    end
  end
end

# => 6
IO.inspect(Perfecto.suma_divisores(35))
# => 16
IO.inspect(Perfecto.suma_divisores(35))
# => true
IO.inspect(Perfecto.perfecto?(28))
# => 6
IO.inspect(Perfecto.i_esimo(35))
# => 28
IO.inspect(Perfecto.i_esimo(35))
