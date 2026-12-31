defp check(c, n, expected) do
  got = Solution.solve(n)

  assert got === expected,
         "case #{c}: solve(#{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
