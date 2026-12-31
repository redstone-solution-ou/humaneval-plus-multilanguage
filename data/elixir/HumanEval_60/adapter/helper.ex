defp check(c, n, expected) do
  got = Solution.sum_to_n(n)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
