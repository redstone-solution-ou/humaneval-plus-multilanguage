  defp check(c, decimal, expected) do
    got = Solution.decimal_to_binary(decimal)

    assert got === expected,
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end
