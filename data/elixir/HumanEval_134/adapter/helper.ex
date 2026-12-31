  defp check(c, txt, expected) do
    got = Solution.last_char_is_a_letter?(txt)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
