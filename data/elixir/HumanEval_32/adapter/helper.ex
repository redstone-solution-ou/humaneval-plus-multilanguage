defp eval_sum(xs, x) do
  xs
  |> Enum.with_index()
  |> Enum.reduce(0.0, fn {coeff, i}, acc -> acc + coeff * :math.pow(x, i) end)
end

defp zero?(xs, x) when is_number(x) do
  x = x * 1.0

  if abs(eval_sum(xs, x)) <= 1.0e-4 do
    true
  else
    d = 1.0e-6 * max(1.0, abs(x))
    lo = eval_sum(xs, x - d)
    hi = eval_sum(xs, x + d)
    lo == 0.0 or hi == 0.0 or (lo < 0.0 and hi > 0.0) or (lo > 0.0 and hi < 0.0)
  end
rescue
  ArithmeticError -> false
end

defp zero?(_xs, _x), do: false

defp check(c, xs, expected) do
  got = Solution.find_zero(xs)

  assert zero?(xs, got),
         "case #{c}: find_zero(#{inspect(xs, limit: :infinity)}) returned #{inspect(got)}, " <>
           "which is not a root; expected a root such as #{inspect(expected)}"
end
