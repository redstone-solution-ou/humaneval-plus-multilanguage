defmodule Solution do
  @doc """
  Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians
  in the last couple of centuries. However, what people don't know is the
  Tribonacci sequence.

  The Tribonacci sequence is defined by the recurrence:

      tri(1) = 3
      tri(n) = 1 + n / 2, if n is even
      tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd

  For example:

      tri(2) = 1 + (2 / 2) = 2
      tri(4) = 3
      tri(3) = tri(2) + tri(1) + tri(4)
             = 2 + 3 + 3 = 8

  Given a non-negative integer `n`, returns a list of the first `n + 1` numbers
  of the Tribonacci sequence, from `tri(0)` to `tri(n)`, as floats.

  ## Examples

      iex> Solution.tri(3)
      [1.0, 3.0, 2.0, 8.0]

  """
  @spec tri(non_neg_integer()) :: [float()]
  def tri(n) do
    raise "not implemented"
  end
end
