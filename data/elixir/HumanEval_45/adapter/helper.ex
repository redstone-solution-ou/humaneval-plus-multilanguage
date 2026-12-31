  defp check(c, a, h, expected) do
    got = Solution.triangle_area(a, h)

    assert close?(got, expected),
           "case #{c}: triangle_area(#{inspect(a)}, #{inspect(h)}) returned #{inspect(got)}, expected #{inspect(expected)}"
  end

  defp close?(got, expected) when is_number(got) do
    abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp close?(_got, _expected), do: false
