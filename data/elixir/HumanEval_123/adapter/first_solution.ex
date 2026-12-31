defmodule Solution do
  @doc """
  Given a positive integer `n`, returns a sorted list of the odd numbers in its
  Collatz sequence.

  The Collatz conjecture is a conjecture in mathematics that concerns a sequence
  defined as follows: start with any positive integer `n`. Then each term is
  obtained from the previous term as follows: if the previous term is even, the
  next term is one half of the previous term. If the previous term is odd, the
  next term is 3 times the previous term plus 1. The conjecture is that no matter
  what value of `n`, the sequence will always reach 1.

  Notes:

    1. The Collatz sequence of 1 is `[1]`.
    2. The returned list is sorted in increasing order.

  ## Examples

  The Collatz sequence for 5 is `[5, 16, 8, 4, 2, 1]`, so the odd numbers are
  only 1 and 5:

      iex> Solution.get_odd_collatz(5)
      [1, 5]

  """
  @spec get_odd_collatz(pos_integer()) :: [pos_integer()]
  def get_odd_collatz(n) do
    n
    |> collect_odds([])
    |> Enum.sort()
  end

  defp collect_odds(1, odds), do: [1 | odds]

  defp collect_odds(n, odds) when rem(n, 2) == 0 do
    collect_odds(div(n, 2), odds)
  end

  defp collect_odds(n, odds) do
    collect_odds(3 * n + 1, [n | odds])
  end
end
