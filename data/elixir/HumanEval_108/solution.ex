defmodule Solution do
  @doc """
  Takes a list of integers and returns the number of elements whose sum of
  digits is greater than 0.

  If a number is negative, then its first signed digit is negative:
  e.g. `-123` has the signed digits `-1`, `2` and `3`.

  ## Examples

      iex> Solution.count_nums([])
      0

      iex> Solution.count_nums([-1, 11, -11])
      1

      iex> Solution.count_nums([1, 1, 2])
      3

  """
  @spec count_nums([integer()]) :: non_neg_integer()
  def count_nums(arr) do
    Enum.count(arr, fn n -> signed_digit_sum(n) > 0 end)
  end

  defp signed_digit_sum(n) when n < 0 do
    [first | rest] = Integer.digits(-n)
    Enum.sum(rest) - first
  end

  defp signed_digit_sum(n), do: n |> Integer.digits() |> Enum.sum()
end
