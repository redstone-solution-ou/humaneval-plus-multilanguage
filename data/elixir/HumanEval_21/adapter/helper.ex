  defp check(c, numbers, expected) do
    got = Solution.rescale_to_unit(numbers)

    assert close_lists?(got, expected),
           "case #{c}: got #{inspect(got, limit: :infinity)}, expected #{inspect(expected, limit: :infinity)}"
  end

  defp close_lists?([], []), do: true

  defp close_lists?([g | got], [e | expected]) do
    close?(g, e) and close_lists?(got, expected)
  end

  defp close_lists?(_got, _expected), do: false

  defp close?(g, e) when is_number(g), do: abs(g - e) <= 1.0e-6 + 1.0e-7 * abs(e)
  defp close?(_g, _e), do: false
