defp check(c, s, n, expected) do
  got = Solution.select_words(s, n)

  assert got === expected,
         "case #{c}: select_words(#{inspect(s)}, #{inspect(n)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
