defp check(c, s, n, expected) do
  got = Solution.fruit_distribution(s, n)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
