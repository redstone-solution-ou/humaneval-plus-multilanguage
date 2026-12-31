defmodule Solution do
  @doc """
  Returns a list of size `n` such that the value of the element at index `i`
  is the factorial of `i` if `i` is even, or the sum of the numbers from 1 to
  `i` otherwise.

  `i` starts from 1.

  The factorial of `i` is the multiplication of the numbers from 1 to `i`
  (1 * 2 * ... * i).

  ## Examples

      iex> Solution.f(5)
      [1, 2, 6, 24, 15]

  """
  @spec f(non_neg_integer()) :: [pos_integer()]
  def f(n) do
    raise "not implemented"
  end
end
