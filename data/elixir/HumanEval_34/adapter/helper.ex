  defp check(c, list, expected) do
    got = Solution.unique(list)

    assert same?(got, expected),
           "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
             "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
  end

  defp same?([g | gs], [e | es]), do: same?(g, e) and same?(gs, es)

  defp same?(got, expected) when is_float(expected) and is_number(got) do
    got == expected or abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp same?(got, expected), do: got == expected
