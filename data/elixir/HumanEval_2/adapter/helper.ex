  defp check(c, number, expected) do
    got = Solution.truncate_number(number)

    assert close?(got, expected),
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end

  defp close?(got, expected) when is_number(got) do
    abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp close?(_got, _expected), do: false
