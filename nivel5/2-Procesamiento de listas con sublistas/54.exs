# 54. Escriba una función que transforme una lista con sublistas en una lista lineal.
# 54. Lista con sublistas -> lista lineal (ver Util.aplanar)
IO.inspect(Util.aplanar([1, [2, [3, 4]], 5, [[6]]]))   # => [1, 2, 3, 4, 5, 6]
