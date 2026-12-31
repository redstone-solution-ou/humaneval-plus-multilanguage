defp check(c, n, expected) do
  got = Solution.special_factorial(n)

  assert got === expected,
         "case #{c}: special_factorial(#{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
