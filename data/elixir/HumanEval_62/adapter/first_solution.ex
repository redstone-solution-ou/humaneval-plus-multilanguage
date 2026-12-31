defmodule Solution do
  @doc """
  Returns the derivative of a polynomial.

  `coefficients` holds the coefficients of the polynomial, from the constant
  term upwards: the element at index 0 is the constant term, the element at
  index 1 is the coefficient of `x`, the element at index 2 is the coefficient
  of `x^2`, and so on.

  The derivative is returned in the same form.

  ## Examples

      iex> Solution.derivative([3, 1, 2, 4, 5])
      [1, 4, 12, 20]

      iex> Solution.derivative([1, 2, 3])
      [2, 6]

  """
  @spec derivative([number()]) :: [number()]
  def derivative(coefficients) do
    coefficients
    |> Enum.drop(1)
    |> Enum.with_index(1)
    |> Enum.map(fn {coefficient, power} -> coefficient * power end)
  end
end
