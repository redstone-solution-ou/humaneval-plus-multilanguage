defp check(c, n, expected) do
  got = Solution.largest_prime_factor(n)

  assert got === expected,
         "case #{c}: largest_prime_factor(#{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
