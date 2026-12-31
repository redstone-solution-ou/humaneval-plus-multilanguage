  defp check(c, x, shift, expected) do
    got = Solution.circular_shift(x, shift)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
