defmodule Solution do
  @doc """
  The FibFib number sequence is a sequence similar to the Fibonacci sequence
  that is defined as follows:

      fibfib(0) == 0
      fibfib(1) == 0
      fibfib(2) == 1
      fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)

  Write a function that efficiently computes the `n`-th element of the FibFib
  number sequence.

  ## Examples

      iex> Solution.fibfib(1)
      0

      iex> Solution.fibfib(5)
      4

      iex> Solution.fibfib(8)
      24

  """
  @spec fibfib(non_neg_integer()) :: non_neg_integer()
  def fibfib(n) do
    raise "not implemented"
  end
end
