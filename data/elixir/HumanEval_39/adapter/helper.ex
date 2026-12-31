  defp check(c, n, expected) do
    got = Solution.prime_fib(n)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
