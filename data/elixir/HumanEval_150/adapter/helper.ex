defp check(c, n, x, y, expected) do
  got = Solution.x_or_y(n, x, y)

  assert got === expected,
         "case #{c}: x_or_y(#{n}, #{x}, #{y}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
