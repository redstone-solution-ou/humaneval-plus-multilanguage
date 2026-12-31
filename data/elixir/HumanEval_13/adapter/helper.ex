defp check(c, a, b, expected) do
  got = Solution.greatest_common_divisor(a, b)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
