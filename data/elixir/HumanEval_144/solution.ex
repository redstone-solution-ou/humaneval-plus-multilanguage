defmodule Solution do
  @doc """
  Simplifies the expression `x * n`.

  Returns `true` if `x * n` evaluates to a whole number and `false` otherwise.
  Both `x` and `n` are string representations of a fraction, in the format
  `<numerator>/<denominator>`, where both the numerator and the denominator are
  positive whole numbers.

  You can assume that `x` and `n` are valid fractions, and that they do not have
  zero as denominator.

  ## Examples

      iex> Solution.simplify("1/5", "5/1")
      true

      iex> Solution.simplify("1/6", "2/1")
      false

      iex> Solution.simplify("7/10", "10/2")
      false

  """
  @spec simplify(String.t(), String.t()) :: boolean()
  def simplify(x, n) do
    {x_num, x_den} = parse_fraction(x)
    {n_num, n_den} = parse_fraction(n)

    rem(x_num * n_num, x_den * n_den) == 0
  end

  defp parse_fraction(fraction) do
    [numerator, denominator] = String.split(fraction, "/")
    {String.to_integer(numerator), String.to_integer(denominator)}
  end
end
