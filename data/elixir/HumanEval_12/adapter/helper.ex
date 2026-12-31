defp check(c, strings, expected) do
  got = Solution.longest(strings)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
