defmodule Solution do
  @doc """
  Given two positive integers `a` and `b`, returns the even digits between `a`
  and `b` (inclusive), in ascending order.

  ## Examples

      iex> Solution.generate_integers(2, 8)
      [2, 4, 6, 8]

      iex> Solution.generate_integers(8, 2)
      [2, 4, 6, 8]

      iex> Solution.generate_integers(10, 14)
      []

  """
  @spec generate_integers(pos_integer(), pos_integer()) :: [pos_integer()]
  def generate_integers(a, b) do
    lower = min(a, b)
    upper = max(a, b)

    Enum.filter([2, 4, 6, 8], fn digit -> digit >= lower and digit <= upper end)
  end
end
