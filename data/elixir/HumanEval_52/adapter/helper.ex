defp check(c, numbers, threshold, expected) do
  got = Solution.below_threshold?(numbers, threshold)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
