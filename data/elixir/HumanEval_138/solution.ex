defmodule Solution do
  @doc """
  Checks whether the integer `n` can be written as the sum of exactly 4 positive even numbers.

  ## Examples

      iex> Solution.equal_to_sum_even?(4)
      false

      iex> Solution.equal_to_sum_even?(6)
      false

      iex> Solution.equal_to_sum_even?(8)
      true

  """
  @spec equal_to_sum_even?(integer()) :: boolean()
  def equal_to_sum_even?(n) do
    n >= 8 and rem(n, 2) == 0
  end
end
