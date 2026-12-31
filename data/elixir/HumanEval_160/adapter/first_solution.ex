defmodule Solution do
  @doc """
  Builds an algebraic expression from the two given lists and returns the
  result of its evaluation.

  `operators` is a list of basic algebra operations, given as strings, and
  `operands` is a list of integers. The operators are placed, in order, between
  the consecutive operands.

  The basic algebra operations:

    * `"+"` - addition
    * `"-"` - subtraction
    * `"*"` - multiplication
    * `"//"` - floor division
    * `"**"` - exponentiation

  The usual precedence rules apply: exponentiation binds tightest and is
  right-associative, then come multiplication and floor division, then addition
  and subtraction (these four are left-associative).

  ## Examples

      iex> Solution.do_algebra(["+", "*", "-"], [2, 3, 4, 5])
      9

  because `2 + 3 * 4 - 5 = 9`.

  ## Notes

    * The length of `operators` is equal to the length of `operands` minus one.
    * `operands` is a list of non-negative integers.
    * `operators` has at least one operator, and `operands` has at least two
      operands.
  """
  @spec do_algebra([String.t()], [non_neg_integer()]) :: integer()
  def do_algebra(operators, operands) do
    [first | rest] = operands
    {value, tokens} = term(first, Enum.zip(operators, rest))
    sum(value, tokens)
  end

  # Addition and subtraction, left-associative.
  defp sum(acc, []), do: acc

  defp sum(acc, [{"+", operand} | rest]) do
    {value, rest} = term(operand, rest)
    sum(acc + value, rest)
  end

  defp sum(acc, [{"-", operand} | rest]) do
    {value, rest} = term(operand, rest)
    sum(acc - value, rest)
  end

  # Multiplication and floor division, left-associative.
  defp term(operand, tokens) do
    {value, rest} = power(operand, tokens)
    product(value, rest)
  end

  defp product(acc, [{"*", operand} | rest]) do
    {value, rest} = power(operand, rest)
    product(acc * value, rest)
  end

  defp product(acc, [{"//", operand} | rest]) do
    {value, rest} = power(operand, rest)
    product(Integer.floor_div(acc, value), rest)
  end

  defp product(acc, tokens), do: {acc, tokens}

  # Exponentiation, right-associative.
  defp power(base, [{"**", operand} | rest]) do
    {exponent, rest} = power(operand, rest)
    {Integer.pow(base, exponent), rest}
  end

  defp power(base, tokens), do: {base, tokens}
end
