defmodule Solution do
  @doc """
  Returns the `n`-th element of the Fib4 number sequence.

  The Fib4 number sequence is similar to the Fibonacci sequence and is defined
  as follows:

      fib4(0) -> 0
      fib4(1) -> 0
      fib4(2) -> 2
      fib4(3) -> 0
      fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)

  Compute the `n`-th element efficiently. Do not use recursion.

  ## Examples

      iex> Solution.fib4(5)
      4

      iex> Solution.fib4(6)
      8

      iex> Solution.fib4(7)
      14

  """
  @spec fib4(non_neg_integer()) :: non_neg_integer()
  def fib4(n) do
    {result, _, _, _} =
      for _ <- 1..n//1, reduce: {0, 0, 2, 0} do
        {a, b, c, d} -> {b, c, d, a + b + c + d}
      end

    result
  end
end
