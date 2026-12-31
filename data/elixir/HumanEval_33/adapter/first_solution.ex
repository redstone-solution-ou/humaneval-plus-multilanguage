defmodule Solution do
  @doc """
  Takes a list and returns a new list that is identical to `list` at the
  (zero-based) indices that are not divisible by three, while its values at the
  indices that are divisible by three are the values of `list` at those same
  indices, but sorted in ascending order.

  ## Examples

      iex> Solution.sort_third([1, 2, 3])
      [1, 2, 3]

      iex> Solution.sort_third([5, 6, 3, 4, 8, 9, 2])
      [2, 6, 3, 4, 8, 9, 5]

  """
  @spec sort_third(list()) :: list()
  def sort_third(list) do
    sorted = list |> Enum.take_every(3) |> Enum.sort()

    list
    |> Enum.chunk_every(3)
    |> Enum.zip_with(sorted, fn [_ | rest], value -> [value | rest] end)
    |> Enum.concat()
  end
end
