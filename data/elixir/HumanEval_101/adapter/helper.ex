defp check(c, s, expected) do
  got = Solution.words_string(s)

  assert got === expected,
         "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
end
