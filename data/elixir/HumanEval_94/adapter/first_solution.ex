defmodule Solution do
  @doc """
  Finds the largest prime value in a list of integers and returns the sum of
  its digits.

  ## Examples

      iex> Solution.skjkasdkd([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3])
      10

      iex> Solution.skjkasdkd([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1])
      25

      iex> Solution.skjkasdkd([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3])
      13

      iex> Solution.skjkasdkd([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6])
      11

      iex> Solution.skjkasdkd([0, 81, 12, 3, 1, 21])
      3

      iex> Solution.skjkasdkd([0, 8, 1, 2, 1, 7])
      7

  """
  @spec skjkasdkd([integer()]) :: pos_integer()
  def skjkasdkd(lst) do
    lst
    |> Enum.sort(:desc)
    |> Enum.find(&prime?/1)
    |> Integer.digits()
    |> Enum.sum()
  end

  defp prime?(n) when n < 2, do: false
  defp prime?(n) when n < 4, do: true
  defp prime?(n) when rem(n, 2) == 0 or rem(n, 3) == 0, do: false
  defp prime?(n), do: no_divisor?(n, 5)

  # Every prime above 3 has the form 6k - 1 or 6k + 1.
  defp no_divisor?(n, d) when d * d > n, do: true
  defp no_divisor?(n, d) when rem(n, d) == 0 or rem(n, d + 2) == 0, do: false
  defp no_divisor?(n, d), do: no_divisor?(n, d + 6)
end
