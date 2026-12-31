defmodule Solution do
  @doc """
  Computes the average of the integers from `n` through `m` (including `n` and
  `m`), where `n` and `m` are two positive integers.

  The average is rounded to the nearest integer (a tie goes to the even integer)
  and returned as a binary string with the prefix `"0b"`.

  If `n` is greater than `m`, returns `-1`.

  ## Examples

      iex> Solution.rounded_avg(1, 5)
      "0b11"

      iex> Solution.rounded_avg(7, 5)
      -1

      iex> Solution.rounded_avg(10, 20)
      "0b1111"

      iex> Solution.rounded_avg(20, 33)
      "0b11010"

  """
  @spec rounded_avg(pos_integer(), pos_integer()) :: String.t() | -1
  def rounded_avg(n, m) do
    if n > m do
      -1
    else
      "0b" <> Integer.to_string(half_to_even(n + m), 2)
    end
  end

  # Divides a non-negative integer by 2 and rounds a tie to the even integer.
  defp half_to_even(sum) do
    half = div(sum, 2)

    if rem(sum, 2) == 1 and rem(half, 2) == 1 do
      half + 1
    else
      half
    end
  end
end
