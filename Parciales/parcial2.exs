defmodule ParcialFeb26 do
  def mayores_que_suma(l, n), do: aux_mayores(l, [], n)

  def aux_mayores([], _, _), do: []
  def aux_mayores([x | t], ant, n) do
    r = aux_mayores(t, [x | ant], n)
    cond do
      x > Enum.sum(Enum.take(ant, n)) -> [x | r]
      true -> r
    end
  end

  def niveles([]), do: []
  def niveles(m) do
    nums = Enum.reject(m, &is_list/1)
    subs = m |> Enum.filter(&is_list/1) |> Enum.concat()
    [nums | niveles(subs)]
  end

  def sin_repetidos(l) do
    Enum.reduce(l, [], fn x, acc ->
      cond do
        Enum.member?(acc, x) -> acc
        true -> acc ++ [x]
      end
    end)
  end

  def repetidos_por_nivel(m) do
    m
    |> niveles()
    |> Enum.map(fn n ->
      n
      |> Enum.filter(fn x -> Enum.count(n, fn y -> y == x end) > 1 end)
      |> sin_repetidos()
    end)
  end
end

IO.inspect(ParcialFeb26.mayores_que_suma([-5, 2, 4, 1, 10], 2))
IO.inspect(ParcialFeb26.repetidos_por_nivel([1, 2, [3, 1, 4], 1, [5, [6, 6], 3, 3], [4, 7]]))
IO.inspect(ParcialFeb26.repetidos_por_nivel([1, 2, [3, 4], [5, [6, 6]]]))
