defmodule Solution do
  @doc """
  Given a list representing a branch of a tree that has non-negative integer nodes,
  your task is to pluck one of the nodes and return it.

  The plucked node should be the node with the smallest even value.
  If multiple nodes with the same smallest even value are found, return the node
  that has the smallest index.

  The plucked node should be returned in a list, `[smallest_value, its_index]`
  (indices start at 0). If there are no even values or the given list is empty,
  return `[]`.

  ## Examples

  2 is the smallest even value, and it has the smallest index:

      iex> Solution.pluck([4, 2, 3])
      [2, 1]

  2 is the smallest even value, and it has the smallest index:

      iex> Solution.pluck([1, 2, 3])
      [2, 1]

      iex> Solution.pluck([])
      []

  0 is the smallest value, but there are two zeros, so we choose the first zero,
  which has the smallest index:

      iex> Solution.pluck([5, 0, 3, 0, 4, 2])
      [0, 1]

  ## Constraints

    * `length(arr) <= 10_000`
    * every node value is `>= 0`
  """
  @spec pluck([non_neg_integer()]) :: [non_neg_integer()]
  def pluck(arr) do
    arr
    |> Enum.with_index()
    |> Enum.filter(fn {value, _index} -> rem(value, 2) == 0 end)
    |> Enum.min(fn -> nil end)
    |> case do
      nil -> []
      {value, index} -> [value, index]
    end
  end
end
