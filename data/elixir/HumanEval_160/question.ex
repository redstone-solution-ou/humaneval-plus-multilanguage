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
    raise "not implemented"
  end
end
