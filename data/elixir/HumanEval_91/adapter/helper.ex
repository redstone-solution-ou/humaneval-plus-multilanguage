  defp check(c, text, expected) do
    got = Solution.is_bored(text)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
