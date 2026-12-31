defp check(c, numbers, expected) do
  got = Solution.sum_squares(numbers)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
