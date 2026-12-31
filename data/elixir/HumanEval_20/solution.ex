defmodule Solution do
  @doc """
  From a supplied list of numbers (of length at least two), selects the two that
  are the closest to each other and returns them in order
  (`{smaller number, larger number}`).

  ## Examples

      iex> Solution.find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2])
      {2.0, 2.2}

      iex> Solution.find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0])
      {2.0, 2.0}

  """
  @spec find_closest_elements([float()]) :: {float(), float()}
  def find_closest_elements(numbers) do
    # Enum.min_by/2 keeps the first pair, in list order, among equal distances.
    {a, b} =
      numbers
      |> pairs()
      |> Enum.min_by(fn {a, b} -> abs(a - b) end)

    {min(a, b), max(a, b)}
  end

  defp pairs([]), do: []
  defp pairs([head | tail]), do: Enum.map(tail, &{head, &1}) ++ pairs(tail)
end
