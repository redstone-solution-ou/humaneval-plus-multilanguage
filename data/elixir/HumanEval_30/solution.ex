defmodule Solution do
  @doc """
  Returns only the positive numbers in the list.

  ## Examples

      iex> Solution.get_positive([-1, 2, -4, 5, 6])
      [2, 5, 6]

      iex> Solution.get_positive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10])
      [5, 3, 2, 3, 9, 123, 1]

  """
  @spec get_positive([number()]) :: [number()]
  def get_positive(numbers) do
    Enum.filter(numbers, &(&1 > 0))
  end
end
