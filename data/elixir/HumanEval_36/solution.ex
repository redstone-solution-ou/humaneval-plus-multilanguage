defmodule Solution do
  @doc """
  Returns the number of times the digit 7 appears in the integers from 0 up to,
  but not including, `n` that are divisible by 11 or 13.

  ## Examples

      iex> Solution.fizz_buzz(50)
      0

      iex> Solution.fizz_buzz(78)
      2

      iex> Solution.fizz_buzz(79)
      3

  """
  @spec fizz_buzz(integer()) :: non_neg_integer()
  def fizz_buzz(n) do
    count(0, n, 0)
  end

  defp count(i, n, acc) when i >= n, do: acc

  defp count(i, n, acc) when rem(i, 11) == 0 or rem(i, 13) == 0 do
    count(i + 1, n, acc + count_sevens(i, 0))
  end

  defp count(i, n, acc), do: count(i + 1, n, acc)

  defp count_sevens(0, acc), do: acc
  defp count_sevens(i, acc) when rem(i, 10) == 7, do: count_sevens(div(i, 10), acc + 1)
  defp count_sevens(i, acc), do: count_sevens(div(i, 10), acc)
end
