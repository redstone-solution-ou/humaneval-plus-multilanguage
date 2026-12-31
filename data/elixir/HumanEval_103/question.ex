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
    raise "not implemented"
  end
end
