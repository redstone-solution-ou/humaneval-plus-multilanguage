defp check(c, numbers, expected) do
  got = Solution.sort_numbers(numbers)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
