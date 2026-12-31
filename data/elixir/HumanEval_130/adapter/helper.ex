  defp check(c, n, expected) do
    got = Solution.tri(n)

    assert close?(got, expected),
           "case #{c}: got #{inspect(got, limit: :infinity)}, " <>
             "expected #{inspect(expected, limit: :infinity)}"
  end

  defp close?([], []), do: true

  defp close?([g | got], [e | expected]) when is_number(g) do
    abs(g - e) <= 1.0e-6 + 1.0e-7 * abs(e) and close?(got, expected)
  end

  defp close?(_got, _expected), do: false
