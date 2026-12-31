defmodule Solution do
  @doc """
  Returns the list with each element incremented by 1.

  ## Examples

      iex> Solution.incr_list([1, 2, 3])
      [2, 3, 4]

      iex> Solution.incr_list([5, 3, 5, 2, 3, 3, 9, 0, 123])
      [6, 4, 6, 3, 4, 4, 10, 1, 124]

  """
  @spec incr_list([number()]) :: [number()]
  def incr_list(list) do
    Enum.map(list, &(&1 + 1))
  end
end
