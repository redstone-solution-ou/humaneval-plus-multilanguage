defmodule Solution do
  @doc """
  Returns the greatest integer in `list` that is greater than zero and whose
  frequency is greater than or equal to the value of the integer itself.

  `list` is a non-empty list of positive integers. The frequency of an integer
  is the number of times it appears in the list.

  Returns `-1` if no such value exists.

  ## Examples

      iex> Solution.search([4, 1, 2, 2, 3, 1])
      2

      iex> Solution.search([1, 2, 2, 3, 3, 3, 4, 4, 4])
      3

      iex> Solution.search([5, 5, 4, 4, 4])
      -1

  """
  @spec search([pos_integer()]) :: integer()
  def search(list) do
    list
    |> Enum.frequencies()
    |> Enum.filter(fn {value, count} -> value > 0 and count >= value end)
    |> Enum.map(fn {value, _count} -> value end)
    |> Enum.max(fn -> -1 end)
  end
end
