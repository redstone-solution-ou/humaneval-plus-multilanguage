defp check(c, a, b, expected) do
  got = Solution.string_xor(a, b)

  assert got === expected,
         "case #{c}: string_xor(#{inspect(a)}, #{inspect(b)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
