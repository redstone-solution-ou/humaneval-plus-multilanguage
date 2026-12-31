defmodule Solution do
  @doc """
  Takes a list of integers and returns `true` if there are three distinct
  elements in the list (elements at three different positions) that sum to
  zero, and `false` otherwise.

  ## Examples

      iex> Solution.triples_sum_to_zero?([1, 3, 5, 0])
      false

      iex> Solution.triples_sum_to_zero?([1, 3, -2, 1])
      true

      iex> Solution.triples_sum_to_zero?([1, 2, 3, 7])
      false

      iex> Solution.triples_sum_to_zero?([2, 4, -5, 3, 9, 7])
      true

      iex> Solution.triples_sum_to_zero?([1])
      false

  """
  @spec triples_sum_to_zero?([integer()]) :: boolean()
  def triples_sum_to_zero?(numbers) do
    raise "not implemented"
  end
end
