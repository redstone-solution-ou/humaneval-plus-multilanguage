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
    sorted_evens = list |> Enum.take_every(2) |> Enum.sort()
    merge(list, sorted_evens)
  end

  # Replaces the values at the even indices with the given values, in order.
  defp merge([_, odd | rest], [even | evens]), do: [even, odd | merge(rest, evens)]
  defp merge([_], [even]), do: [even]
  defp merge([], []), do: []
end
