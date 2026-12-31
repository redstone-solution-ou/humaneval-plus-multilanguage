defp check(c, text, expected) do
  got = Solution.string_to_md5(text)

  assert got === expected,
         "case #{c}: string_to_md5(#{inspect(text)}) returned #{inspect(got)}, expected #{inspect(expected)}"
end
