  defp check(c, list, expected) do
    got = Solution.sort_even(list)

    assert same?(got, expected),
           "case #{c}: got #{inspect(got, charlists: :as_lists)}, " <>
             "expected #{inspect(expected, charlists: :as_lists)}"
  end

  defp same?([g | gs], [e | es]), do: same?(g, e) and same?(gs, es)

  defp same?(got, expected) when is_number(got) and is_float(expected) do
    abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp same?(got, expected), do: got === expected
