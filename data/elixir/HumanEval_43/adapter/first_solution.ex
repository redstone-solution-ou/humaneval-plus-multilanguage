defmodule Solution do
  @doc """
  Takes a list of integers and returns `true` if there are two distinct
  elements in the list (elements at different positions) that sum to zero,
  and `false` otherwise.

  ## Examples

      iex> Solution.pairs_sum_to_zero?([1, 3, 5, 0])
      false

      iex> Solution.pairs_sum_to_zero?([1, 3, -2, 1])
      false

      iex> Solution.pairs_sum_to_zero?([1, 2, 3, 7])
      false

      iex> Solution.pairs_sum_to_zero?([2, 4, -5, 3, 5, 7])
      true

      iex> Solution.pairs_sum_to_zero?([1])
      false

  """
  @spec pairs_sum_to_zero?([integer()]) :: boolean()
  def pairs_sum_to_zero?(list) do
    zero_pair?(list, MapSet.new())
  end

  defp zero_pair?([], _seen), do: false

  defp zero_pair?([head | tail], seen) do
    MapSet.member?(seen, -head) or zero_pair?(tail, MapSet.put(seen, head))
  end
end
