defmodule Solution do
  @doc """
  Takes a non-negative integer `n` and returns the list of the prime numbers
  that are less than `n`, in ascending order.

  ## Examples

      iex> Solution.count_up_to(5)
      [2, 3]

      iex> Solution.count_up_to(11)
      [2, 3, 5, 7]

      iex> Solution.count_up_to(0)
      []

      iex> Solution.count_up_to(20)
      [2, 3, 5, 7, 11, 13, 17, 19]

      iex> Solution.count_up_to(1)
      []

      iex> Solution.count_up_to(18)
      [2, 3, 5, 7, 11, 13, 17]

  """
  @spec count_up_to(non_neg_integer()) :: [pos_integer()]
  def count_up_to(n) do
    Enum.filter(2..(n - 1)//1, &prime?(&1, 2))
  end

  # Trial division of `k` (k >= 2) by each divisor from `d` up to sqrt(k).
  defp prime?(k, d) when d * d > k, do: true
  defp prime?(k, d) when rem(k, d) == 0, do: false
  defp prime?(k, d), do: prime?(k, d + 1)
end
