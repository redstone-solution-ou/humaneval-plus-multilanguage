  defp check(c, words, expected) do
    got = Solution.find_max(words)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
