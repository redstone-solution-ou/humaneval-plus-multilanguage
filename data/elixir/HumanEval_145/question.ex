defmodule Solution do
  @doc """
  Sorts the given list of integers in ascending order according to the
  sum of their digits.

  Note: if there are several items with the same sum of their digits,
  order them based on their index in the original list.

  ## Examples

      iex> Solution.order_by_points([1, 11, -1, -11, -12])
      [-1, -11, 1, -12, 11]

      iex> Solution.order_by_points([])
      []

  """
  @spec order_by_points([integer()]) :: [integer()]
  def order_by_points(nums) do
    raise "not implemented"
  end
end
