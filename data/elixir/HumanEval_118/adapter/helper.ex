defp check(c, word, expected) do
  got = Solution.get_closest_vowel(word)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
