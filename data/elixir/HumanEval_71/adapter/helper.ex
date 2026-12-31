  defp check(c, side_a, side_b, side_c, expected) do
    got = Solution.triangle_area(side_a, side_b, side_c)

    assert matches?(got, expected),
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end

  defp matches?(got, expected) when is_float(expected) do
    is_number(got) and abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp matches?(got, expected), do: got == expected
