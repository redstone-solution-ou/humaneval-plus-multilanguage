defmodule Solution do
  @doc """
  Returns the 2nd smallest element of a list of integers.

  Equal elements count only once. Returns `nil` if there is no such element.

  ## Examples

      iex> Solution.next_smallest([1, 2, 3, 4, 5])
      2

      iex> Solution.next_smallest([5, 1, 4, 3, 2])
      2

      iex> Solution.next_smallest([])
      nil

      iex> Solution.next_smallest([1, 1])
      nil

  """
  @spec next_smallest([integer()]) :: integer() | nil
  def next_smallest(list) do
    list
    |> Enum.uniq()
    |> Enum.sort()
    |> Enum.at(1)
  end
end
