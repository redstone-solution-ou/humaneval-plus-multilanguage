defmodule Solution do
  @doc """
  Takes 3 numbers.

  Returns `true` if one of the numbers is equal to the sum of the other two,
  and all numbers are integers. Returns `false` in any other case.

  A float is never an integer here, even when it has no fractional part.

  ## Examples

      iex> Solution.any_int(5, 2, 7)
      true

      iex> Solution.any_int(3, 2, 2)
      false

      iex> Solution.any_int(3, -2, 1)
      true

      iex> Solution.any_int(3.6, -2.2, 2)
      false

  """
  @spec any_int(number(), number(), number()) :: boolean()
  def any_int(x, y, z) do
    is_integer(x) and is_integer(y) and is_integer(z) and
      (x + y == z or x + z == y or y + z == x)
  end
end
