defmodule Solution do
  @doc """
  Returns the sum of the magnitudes of the integers in the list `arr`,
  multiplied by the product of the signs of all the numbers in the list,
  where each sign is represented by `1`, `-1` or `0`.

  Returns `nil` for an empty list.

  ## Examples

      iex> Solution.prod_signs([1, 2, 2, -4])
      -9

      iex> Solution.prod_signs([0, 1])
      0

      iex> Solution.prod_signs([])
      nil

  """
  @spec prod_signs([integer()]) :: integer() | nil
  def prod_signs(arr) do
    raise "not implemented"
  end
end
