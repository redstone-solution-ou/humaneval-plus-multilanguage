  defp check(c, word, expected) do
    got = Solution.vowels_count(word)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
