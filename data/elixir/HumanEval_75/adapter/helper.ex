defp check(c, a, expected) do
  got = Solution.multiply_prime?(a)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
