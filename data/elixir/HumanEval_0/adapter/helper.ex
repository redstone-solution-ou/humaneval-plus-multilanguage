defp check(c, numbers, threshold, expected) do
  got = Solution.has_close_elements?(numbers, threshold)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
