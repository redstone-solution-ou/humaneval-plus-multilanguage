defmodule Solution do
  @doc """
  Takes a list and returns a new list that is identical to `list` at the odd
  indices, while its values at the even indices are equal to the values at the
  even indices of `list`, but sorted in ascending order.

  Indices start at 0.

  ## Examples

      iex> Solution.sort_even([1, 2, 3])
      [1, 2, 3]

      iex> Solution.sort_even([5, 6, 3, 4])
      [3, 6, 5, 4]

  """
  @spec sort_even([number()]) :: [number()]
  def sort_even(list) do
    raise "not implemented"
  end
end
