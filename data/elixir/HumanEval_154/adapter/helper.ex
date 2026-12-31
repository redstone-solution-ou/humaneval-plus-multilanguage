  defp check(c, word, pattern, expected) do
    got = Solution.cycpattern?(word, pattern)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
