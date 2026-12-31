  defp check(c, a, b, expected) do
    got = Solution.compare_one(a, b)

    assert same?(got, expected),
           "case #{c}: compare_one(#{inspect(a)}, #{inspect(b)}) returned #{inspect(got)}, expected #{inspect(expected)}"
  end

  defp same?(got, expected) when is_float(got) and is_float(expected) do
    abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
  end

  defp same?(got, expected), do: got === expected
