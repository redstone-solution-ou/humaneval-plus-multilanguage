  defp check(c, numbers, expected) do
    got = Solution.get_positive(numbers)

    assert matches?(got, expected),
           "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
             "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
  end

  defp matches?([], []), do: true
  defp matches?([g | gs], [e | es]), do: matches?(g, e) and matches?(gs, es)

  defp matches?(got, expected) when is_number(got) and is_float(expected) do
    abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp matches?(got, expected), do: got === expected
