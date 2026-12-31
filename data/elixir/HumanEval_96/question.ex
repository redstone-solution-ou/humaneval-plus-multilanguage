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
    raise "not implemented"
  end
end
