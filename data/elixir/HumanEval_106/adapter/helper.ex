defp check(c, n, expected) do
  got = Solution.f(n)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
end
