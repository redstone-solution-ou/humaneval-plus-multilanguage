defmodule Solution do
  @doc """
  Checks whether any two numbers in the given list are closer to each other
  than the given threshold.

  ## Examples

      iex> Solution.has_close_elements?([1.0, 2.0, 3.0], 0.5)
      false

      iex> Solution.has_close_elements?([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3)
      true

  """
  @spec has_close_elements?([float()], float()) :: boolean()
  def has_close_elements?(numbers, threshold) do
    numbers
    |> Enum.sort()
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.any?(fn [a, b] -> b - a < threshold end)
  end
end
