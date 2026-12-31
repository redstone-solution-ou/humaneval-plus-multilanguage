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
    dxs =
      xs
      |> Enum.with_index()
      |> Enum.drop(1)
      |> Enum.map(fn {coeff, i} -> coeff * i end)

    newton(xs, dxs, 0.0, 1000)
  end

  # Newton's method from 0, which converges to a zero near the origin.
  defp newton(_xs, _dxs, x, 0), do: x

  defp newton(xs, dxs, x, steps) do
    fx = poly(xs, x)

    if abs(fx) < 1.0e-5 do
      x
    else
      newton(xs, dxs, x - fx / poly(dxs, x), steps - 1)
    end
  end
end
