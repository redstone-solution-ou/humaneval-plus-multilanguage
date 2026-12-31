defp check(c, numbers, expected) do
  got = Solution.by_length(numbers)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
end
