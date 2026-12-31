  defp check(c, n, expected) do
    got = Solution.equal_to_sum_even?(n)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
