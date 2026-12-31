defmodule Solution do
  @doc """
  Given a list of integers, returns the list in strange order.

  Strange sorting is when you start with the minimum value, then the maximum
  of the remaining integers, then the minimum, and so on.

  ## Examples

      iex> Solution.strange_sort_list([1, 2, 3, 4])
      [1, 4, 2, 3]

      iex> Solution.strange_sort_list([5, 5, 5, 5])
      [5, 5, 5, 5]

      iex> Solution.strange_sort_list([])
      []

  """
  @spec strange_sort_list([integer()]) :: [integer()]
  def strange_sort_list(list) do
    ascending = Enum.sort(list)
    descending = Enum.reverse(ascending)

    ascending
    |> Enum.zip(descending)
    |> Enum.flat_map(fn {min, max} -> [min, max] end)
    |> Enum.take(length(list))
  end
end
