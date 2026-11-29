# 28. Escriba una función que determine si una lista de {0,1}, donde cada 0 representa un paréntesis que abre y cada 1 un
# paréntesis que cierra, está balanceada (es decir, que cada 0 tiene su 1 correspondiente de acuerdo a las reglas que
# siguen los paréntesis). Ej: (001101) está balanceada y (1001010) no lo está
# 28. Lista de {0,1} balanceada (0 abre, 1 cierra).
defmodule Balanceada do
  def balanceada(lista) do
    revisar(lista, 0)
  end

  # revisar(resto, abiertos): abiertos = paréntesis que abrieron y todavía no se cerraron
  def revisar([], abiertos) do
    abiertos == 0
  end

  def revisar([hd | tl], abiertos) do
    cond do
      hd == 0 -> revisar(tl, abiertos + 1)
      abiertos == 0 -> false
      true -> revisar(tl, abiertos - 1)
    end
  end
end

IO.inspect(Balanceada.balanceada([0, 0, 1, 1, 0, 1]))      # => true
IO.inspect(Balanceada.balanceada([1, 0, 0, 1, 0, 1, 0]))   # => false
IO.inspect(Balanceada.balanceada([0, 1]))                  # => true
IO.inspect(Balanceada.balanceada([0, 0, 1]))               # => false
IO.inspect(Balanceada.balanceada([]))                      # => true
