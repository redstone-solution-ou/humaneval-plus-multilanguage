defmodule Solution do
  @doc """
  Returns the largest index of an element which is not greater than or equal
  to the element immediately preceding it.

  Indices are zero-based. If no such element exists, returns `-1`. The given
  list will not contain duplicate values.

  ## Examples

      iex> Solution.can_arrange([1, 2, 4, 3, 5])
      3

      iex> Solution.can_arrange([1, 2, 3])
      -1

  """
  @spec can_arrange([number()]) :: integer()
  def can_arrange(arr) do
    raise "not implemented"
  end
end
