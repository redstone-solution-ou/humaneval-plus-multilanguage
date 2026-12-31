defp check(c, s, expected) do
  got = Solution.decode_shift(s)

  assert got === expected,
         "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
end
