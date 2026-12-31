defmodule Solution do
  @doc """
  Returns the sorted, unique elements that are common to both lists.

  ## Examples

      iex> Solution.common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121])
      [1, 5, 653]

      iex> Solution.common([5, 3, 2, 8], [3, 2])
      [2, 3]

  """
  @spec common([integer() | String.t()], [integer() | String.t()]) :: [integer() | String.t()]
  def common(list1, list2) do
    list1
    |> MapSet.new()
    |> MapSet.intersection(MapSet.new(list2))
    |> Enum.sort()
  end
end
