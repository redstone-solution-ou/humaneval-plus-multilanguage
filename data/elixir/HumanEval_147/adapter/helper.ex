  defp check(c, n, expected) do
    got = Solution.get_max_triples(n)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
