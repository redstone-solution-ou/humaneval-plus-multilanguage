defp check(c, interval1, interval2, expected) do
  got = Solution.intersection(interval1, interval2)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
