defmodule Solution do
  @doc """
  Takes two positive integers `x` and `y` and returns the biggest even
  integer that is in the range from `x` to `y`, inclusive. If there is no
  such number, returns `-1`.

  ## Examples

      iex> Solution.choose_num(12, 15)
      14

      iex> Solution.choose_num(13, 12)
      -1

  """
  @spec choose_num(pos_integer(), pos_integer()) :: integer()
  def choose_num(x, y) do
    biggest_even = y - rem(y, 2)

    if biggest_even >= x, do: biggest_even, else: -1
  end
end
