# 21. Escriba una función que determine la Varianza de una lista de números: Varianza = Sumatoria (Xi - Media)
# 2/ (n - 1).
# Siendo Xi cada uno de los n elementos de la lista.
defmodule Varianza do
  def suma([]), do: 0
  def suma([hd | tl]), do: hd + suma(tl)

  def media(ls) do
    suma(ls) / length(ls)
  end

  def suma_cuadrados([], _m) do
    0
  end

  def suma_cuadrados([hd | tl], m) do
    (hd - m) * (hd - m) + suma_cuadrados(tl, m)
  end

  def varianza(ls) do
    m = media(ls)
    suma_cuadrados(ls, m) / (length(ls) - 1)
  end
end

IO.inspect(Varianza.varianza([2, 4, 4, 4, 5, 5, 7, 9, 9, 9, 9, 9, 9, 99, 9, 9, 9, 9, 9]))
