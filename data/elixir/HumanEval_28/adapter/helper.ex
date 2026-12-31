defp check(c, strings, expected) do
  got = Solution.concatenate(strings)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
