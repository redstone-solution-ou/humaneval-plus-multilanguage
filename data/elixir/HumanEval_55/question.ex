defmodule Solution do
  @doc """
  Returns the `n`-th Fibonacci number.

  ## Examples

      iex> Solution.fib(10)
      55

      iex> Solution.fib(1)
      1

      iex> Solution.fib(8)
      21

  """
  @spec fib(non_neg_integer()) :: non_neg_integer()
  def fib(n) when is_integer(n) and n >= 0 do
    raise "not implemented"
  end
end
