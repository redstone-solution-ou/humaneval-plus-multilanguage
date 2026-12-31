defmodule Solution do
  @doc """
  Given a list of numbers (of at least two elements), applies a linear transform
  to that list, such that the smallest number will become 0 and the largest will
  become 1.

  ## Examples

      iex> Solution.rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0])
      [0.0, 0.25, 0.5, 0.75, 1.0]

  """
  @spec rescale_to_unit([float()]) :: [float()]
  def rescale_to_unit(numbers) do
    {min, max} = Enum.min_max(numbers)
    range = max - min

    Enum.map(numbers, fn x -> (x - min) / range end)
  end
end
