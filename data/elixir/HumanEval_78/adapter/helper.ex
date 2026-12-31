  defp check(c, num, expected) do
    got = Solution.hex_key(num)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
