defmodule Solution do
  @doc """
  You are given a positive integer `n`. You have to create a list `a` of `n` integers.
  For each `i` (1 ≤ i ≤ n), the value of `a[i]` is `i * i - i + 1` (the positions
  are counted from 1).

  Returns the number of triples `{a[i], a[j], a[k]}` of `a` where `i < j < k`,
  and `a[i] + a[j] + a[k]` is a multiple of 3.

  ## Examples

      iex> Solution.get_max_triples(5)
      1

  Explanation: `a = [1, 3, 7, 13, 21]`, and the only valid triple is `{1, 7, 13}`.
  """
  @spec get_max_triples(pos_integer()) :: non_neg_integer()
  def get_max_triples(n) do
    # a[i] is a multiple of 3 when rem(i, 3) == 2, and has remainder 1 otherwise.
    # A sum of three values is a multiple of 3 only when all remainders are equal.
    zeros = div(n + 1, 3)
    ones = n - zeros
    choose_three(zeros) + choose_three(ones)
  end

  defp choose_three(m), do: div(m * (m - 1) * (m - 2), 6)
end
