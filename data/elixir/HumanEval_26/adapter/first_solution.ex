defmodule Solution do
  @doc """
  From a list of integers, removes all elements that occur more than once.

  Keeps the order of the elements left the same as in the input.

  ## Examples

      iex> Solution.remove_duplicates([1, 2, 3, 2, 4])
      [1, 3, 4]

  """
  @spec remove_duplicates([integer()]) :: [integer()]
  def remove_duplicates(numbers) do
    counts = Enum.frequencies(numbers)
    Enum.filter(numbers, fn n -> counts[n] == 1 end)
  end
end
