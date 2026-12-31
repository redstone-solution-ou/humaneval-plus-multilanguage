  defp check(c, operations, expected) do
    got = Solution.below_zero?(operations)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
