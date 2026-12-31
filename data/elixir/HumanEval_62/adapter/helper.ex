defp check(c, coefficients, expected) do
  got = Solution.derivative(coefficients)

  assert same_list?(got, expected),
         "case #{c}: got #{inspect(got, charlists: :as_lists, limit: :infinity)}, " <>
           "expected #{inspect(expected, charlists: :as_lists, limit: :infinity)}"
end

defp same_list?(got, expected) when is_list(got) and length(got) == length(expected) do
  got
  |> Enum.zip(expected)
  |> Enum.all?(fn {g, e} -> same_number?(g, e) end)
end

defp same_list?(_got, _expected), do: false

defp same_number?(got, expected) when is_number(got) and is_float(expected) do
  abs(got - expected) <= 1.0e-6 + 1.0e-7 * abs(expected)
end

defp same_number?(got, expected), do: got == expected
