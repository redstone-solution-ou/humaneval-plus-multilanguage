defp check(c, sentence, expected) do
  got = Solution.words_in_sentence(sentence)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
