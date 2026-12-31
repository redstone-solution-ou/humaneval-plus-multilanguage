defmodule Solution do
  @doc """
  Determines whether the length of the intersection of two intervals is a prime
  number.

  Each interval is a tuple `{start, finish}` of two integers, for example
  `{1, 2}`. The intervals are closed, which means that the interval
  `{start, finish}` includes both `start` and `finish`. For each given interval,
  it is assumed that its start is less than or equal to its end.

  For example, the intersection of the intervals `{1, 3}` and `{2, 4}` is
  `{2, 3}`. Its length is 1, which is not a prime number.

  Returns `"YES"` if the length of the intersection is a prime number, and
  `"NO"` otherwise. If the two intervals don't intersect, returns `"NO"`.

  ## Examples

      iex> Solution.intersection({1, 2}, {2, 3})
      "NO"

      iex> Solution.intersection({-1, 1}, {0, 4})
      "NO"

      iex> Solution.intersection({-3, -1}, {-5, 5})
      "YES"

  """
  @spec intersection({integer(), integer()}, {integer(), integer()}) :: String.t()
  def intersection(interval1, interval2) do
    {start1, finish1} = interval1
    {start2, finish2} = interval2
    length = min(finish1, finish2) - max(start1, start2)

    if prime?(length), do: "YES", else: "NO"
  end

  defp prime?(n) when n < 2, do: false
  defp prime?(n), do: no_divisor_from?(n, 2)

  defp no_divisor_from?(n, d) when d * d > n, do: true
  defp no_divisor_from?(n, d) when rem(n, d) == 0, do: false
  defp no_divisor_from?(n, d), do: no_divisor_from?(n, d + 1)
end
