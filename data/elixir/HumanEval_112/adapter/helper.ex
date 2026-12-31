  defp check(c, s, chars, expected) do
    got = Solution.reverse_delete(s, chars)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
