defmodule Solution do
  @doc """
  Given a list of numbers, returns whether or not they are sorted
  in ascending order. If the list has more than 1 duplicate of the same
  number, returns `false`. Assume no negative numbers and only integers.

  ## Examples

      iex> Solution.is_sorted([5])
      true

      iex> Solution.is_sorted([1, 2, 3, 4, 5])
      true

      iex> Solution.is_sorted([1, 3, 2, 4, 5])
      false

      iex> Solution.is_sorted([1, 2, 3, 4, 5, 6])
      true

      iex> Solution.is_sorted([1, 2, 3, 4, 5, 6, 7])
      true

      iex> Solution.is_sorted([1, 3, 2, 4, 5, 6, 7])
      false

      iex> Solution.is_sorted([1, 2, 2, 3, 3, 4])
      true

      iex> Solution.is_sorted([1, 2, 2, 2, 3, 4])
      false

  """
  @spec is_sorted([non_neg_integer()]) :: boolean()
  def is_sorted(list) do
    ascending?(list) and not triplicate?(list)
  end

  defp ascending?([a, b | _]) when a > b, do: false
  defp ascending?([_ | rest]), do: ascending?(rest)
  defp ascending?([]), do: true

  # In a sorted list, equal numbers are adjacent.
  defp triplicate?([a, a, a | _]), do: true
  defp triplicate?([_ | rest]), do: triplicate?(rest)
  defp triplicate?([]), do: false
end
