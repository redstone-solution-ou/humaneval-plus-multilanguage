defp check(c, grid, capacity, expected) do
  got = Solution.max_fill(grid, capacity)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
