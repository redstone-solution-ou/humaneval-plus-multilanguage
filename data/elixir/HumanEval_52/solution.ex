defmodule Solution do
  @doc """
  Returns `true` if all numbers in the list `numbers` are below `threshold`,
  and `false` otherwise.

  ## Examples

      iex> Solution.below_threshold?([1, 2, 4, 10], 100)
      true

      iex> Solution.below_threshold?([1, 20, 4, 10], 5)
      false

  """
  @spec below_threshold?([number()], integer()) :: boolean()
  def below_threshold?(numbers, threshold) do
    Enum.all?(numbers, &(&1 < threshold))
  end
end
