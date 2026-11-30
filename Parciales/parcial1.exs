defmodule ParcialDic25 do
  def entre_vecinos([a, b, c | t]) do
    r = entre_vecinos([b, c | t])
    cond do
      (b > a and b < c) or (b < a and b > c) -> [b | r]
      true -> r
    end
  end
  def entre_vecinos(_), do: []

  def niveles([]), do: []
  def niveles(m) do
    nums = Enum.reject(m, &is_list/1)
    subs = m |> Enum.filter(&is_list/1) |> Enum.concat()
    [nums | niveles(subs)]
  end

  def promedios(m) do
    m
    |> niveles()
    |> Enum.reject(fn n -> n == [] end)
    |> Enum.map(fn n -> round(Enum.sum(n) / length(n) * 100) / 100 end)
  end
end

IO.inspect(ParcialDic25.entre_vecinos([5, 3, 4, 2, 1, 3, 2, 4]))
IO.inspect(ParcialDic25.promedios([2, [3, 2, 2], 4, [2, [2, 3], 6], 3, [4, 4]]))
