defmodule Solution do
  @doc """
  From a given list of integers, generates a list of the rolling maximum
  element found until the given moment in the sequence.

  ## Examples

      iex> Solution.rolling_max([1, 2, 3, 2, 3, 4, 2])
      [1, 2, 3, 3, 3, 4, 4]

  """
  @spec rolling_max([integer()]) :: [integer()]
  def rolling_max(numbers) do
    Enum.scan(numbers, &max/2)
  end
end
