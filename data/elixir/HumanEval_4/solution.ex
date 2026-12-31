defmodule Solution do
  @doc """
  For a given list of input numbers, calculates the Mean Absolute Deviation
  around the mean of this dataset.

  Mean Absolute Deviation is the average absolute difference between each
  element and a centerpoint (the mean in this case):

      MAD = average | x - x_mean |

  ## Examples

      iex> Solution.mean_absolute_deviation([1.0, 2.0, 3.0, 4.0])
      1.0

  """
  @spec mean_absolute_deviation([float()]) :: float()
  def mean_absolute_deviation(numbers) do
    center = mean(numbers)

    numbers
    |> Enum.map(fn x -> abs(x - center) end)
    |> mean()
  end

  defp mean(values), do: Enum.sum(values) / length(values)
end
