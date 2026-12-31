  defp check(c, numbers, expected) do
    got = Solution.double_the_difference(numbers)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
