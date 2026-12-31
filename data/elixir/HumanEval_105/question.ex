defmodule Solution do
  @doc """
  Given a list of integers, keeps the integers that are between 1 and 9 inclusive,
  sorts them, reverses the resulting list, and then replaces each digit by its
  corresponding name from "One", "Two", "Three", "Four", "Five", "Six", "Seven",
  "Eight", "Nine".

  Any integer outside of the range 1 to 9 is ignored. If the list is empty,
  returns an empty list.

  ## Examples

      iex> Solution.by_length([2, 1, 1, 4, 5, 8, 2, 3])
      ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]

      iex> Solution.by_length([])
      []

      iex> Solution.by_length([1, -1, 55])
      ["One"]

  In the first example, the sorted list is `[1, 1, 2, 2, 3, 4, 5, 8]` and the
  reversed list is `[8, 5, 4, 3, 2, 2, 1, 1]`.
  """
  @spec by_length([integer()]) :: [String.t()]
  def by_length(numbers) do
    raise "not implemented"
  end
end
