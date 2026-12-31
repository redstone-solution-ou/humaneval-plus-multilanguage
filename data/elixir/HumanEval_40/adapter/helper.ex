defp check(c, numbers, expected) do
  got = Solution.triples_sum_to_zero?(numbers)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
