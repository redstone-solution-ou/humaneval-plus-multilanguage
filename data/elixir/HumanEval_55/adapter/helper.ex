defp check(c, n, expected) do
  got = Solution.fib(n)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
