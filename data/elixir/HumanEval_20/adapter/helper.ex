  defp check(c, numbers, expected) do
    got = Solution.find_closest_elements(numbers)

    assert close?(got, expected),
           "case #{c}: got #{inspect(got)}, expected #{inspect(expected)}"
  end

  defp close?({a, b}, {x, y}), do: close?(a, x) and close?(b, y)

  defp close?(got, expected) when is_number(got) and is_number(expected) do
    abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp close?(_got, _expected), do: false
