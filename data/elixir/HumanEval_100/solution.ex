defmodule Solution do
  @doc """
  Given a positive integer `n`, you have to make a pile of `n` levels of stones.

  The first level has `n` stones.
  The number of stones in the next level is:

    * the next odd number if `n` is odd.
    * the next even number if `n` is even.

  Returns the number of stones in each level in a list, where the element at
  index `i` represents the number of stones in the level `i + 1`.

  ## Examples

      iex> Solution.make_a_pile(3)
      [3, 5, 7]

  """
  @spec make_a_pile(pos_integer()) :: [pos_integer()]
  def make_a_pile(n) do
    Enum.map(0..(n - 1)//1, fn i -> n + 2 * i end)
  end
end
