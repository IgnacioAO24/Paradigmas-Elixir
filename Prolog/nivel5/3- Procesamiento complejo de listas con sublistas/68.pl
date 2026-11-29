# 68. Escriba una función (en Funcional) o un predicado (en Lógica) que reciba una lista de números L y un número entero
# N (N > 0). El programa debe devolver una lista R con los elementos de L que sean estrictamente mayores a la suma
# de sus N antecesores inmediatos. Si un elemento tiene menos de N antecesores (por estar al principio de la lista), se
# debe comparar contra la suma de todos los que tenga disponibles. La lista puede contener números negativos.
# Ejemplo: Entrada: L = [-5, 2, 4, 1, 10], N = 2 Resultado: R = [2, 4, 10]
# (en este caso el primer elemento es -5 y la suma de los anteriores es 0, ya que no existe ninguno antes. Entonces -5
# no se incluye ya que no es mayor que 0).
# 68. Elementos estrictamente mayores que la suma de sus N antecesores inmediatos
defmodule MayoresQueAntecesores do
  def filtrar(lista, n), do: revisar(lista, n, [])

  # antes: elementos ya vistos, el más reciente primero
  def revisar([], _n, _antes), do: []

  def revisar([hd | tl], n, antes) do
    s = Enum.sum(Enum.take(antes, n))

    cond do
      hd > s -> [hd | revisar(tl, n, [hd | antes])]
      true -> revisar(tl, n, [hd | antes])
    end
  end
end

IO.inspect(MayoresQueAntecesores.filtrar([-5, 2, 4, 1, 10], 2))   # => [2, 4, 10]
