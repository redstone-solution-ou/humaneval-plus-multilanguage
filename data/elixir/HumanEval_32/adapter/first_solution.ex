defmodule Solution do
  @doc """
  Evaluates the polynomial with coefficients `xs` at the point `x`.

  Returns `xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n`.
  """
  @spec poly([number()], number()) :: number()
  def poly(xs, x) do
    xs
    |> Enum.with_index()
    |> Enum.map(fn {coeff, i} -> coeff * :math.pow(x, i) end)
    |> Enum.sum()
  end

  @doc """
  Finds a zero of a polynomial.

  `xs` are the coefficients of the polynomial, from the constant term up.
  `find_zero/1` returns a float `x` such that `poly(xs, x)` is 0 (within a
  small numerical error). It returns only one zero, even if there are many.

  Moreover, `find_zero/1` only takes a list `xs` that has an even number of
  coefficients and a non-zero leading (last) coefficient, as this guarantees
  a solution.

  ## Examples

      # f(x) = 1 + 2x
      iex> Float.round(Solution.find_zero([1, 2]), 2)
      -0.5

      # (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
      iex> Float.round(Solution.find_zero([-6, 11, -6, 1]), 2)
      1.0

  """
  @spec find_zero([integer()]) :: float()
  def find_zero(xs) do
    {lo, hi} = bracket(xs, -1.0, 1.0)
    bisect(xs, lo, hi, poly(xs, lo))
  end

  # Widens the interval until the polynomial changes sign on it.
  defp bracket(xs, lo, hi) do
    if same_sign?(poly(xs, lo), poly(xs, hi)) do
      bracket(xs, lo * 2.0, hi * 2.0)
    else
      {lo, hi}
    end
  end

  # Halves the interval until no double lies strictly between its ends.
  defp bisect(xs, lo, hi, f_lo) do
    mid = (lo + hi) / 2.0

    if mid <= lo or mid >= hi do
      Enum.min_by([lo, hi], fn x -> abs(poly(xs, x)) end)
    else
      f_mid = poly(xs, mid)

      cond do
        f_mid == 0 -> mid
        same_sign?(f_mid, f_lo) -> bisect(xs, mid, hi, f_mid)
        true -> bisect(xs, lo, mid, f_lo)
      end
    end
  end

  defp same_sign?(a, b), do: (a > 0 and b > 0) or (a < 0 and b < 0)
end
