  defp check(c, list, expected) do
    got = Solution.sort_third(list)

    assert same?(got, expected),
           "case #{c}: got #{show(got)}, expected #{show(expected)}"
  end

  defp same?(got, expected) when is_float(expected) do
    is_number(got) and
      (got == expected or abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected))
  end

  defp same?([g | got], [e | expected]), do: same?(g, e) and same?(got, expected)
  defp same?(got, expected), do: got === expected

  defp show(value), do: inspect(value, charlists: :as_lists, limit: :infinity)
