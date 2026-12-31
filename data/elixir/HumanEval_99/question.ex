defmodule Solution do
  @doc """
  Takes a string that represents a number and returns the closest integer to it.
  If the number is equidistant from two integers, rounds it away from zero.

  ## Examples

      iex> Solution.closest_integer("10")
      10

      iex> Solution.closest_integer("15.3")
      15

  ## Note

  Rounding away from zero means that if the given number is equidistant from two
  integers, the one to return is the one that is the farthest from zero. For
  example, `closest_integer("14.5")` returns `15` and `closest_integer("-14.5")`
  returns `-15`.
  """
  @spec closest_integer(String.t()) :: integer()
  def closest_integer(value) do
    raise "not implemented"
  end
end
