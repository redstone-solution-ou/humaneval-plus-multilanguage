defp check(c, string, substring, expected) do
  got = Solution.how_many_times(string, substring)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
