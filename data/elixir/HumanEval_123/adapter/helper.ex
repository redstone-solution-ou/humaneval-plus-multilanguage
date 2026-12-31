defp check(c, n, expected) do
  got = Solution.get_odd_collatz(n)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
end
