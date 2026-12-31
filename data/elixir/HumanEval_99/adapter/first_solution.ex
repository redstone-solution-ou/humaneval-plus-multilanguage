defmodule Solution do
  @doc """
  Takes a string that represents a number and returns the closest integer to it.
  If the number is equidistant from two integers, rounds it away from zero.

  The string is read as a 64-bit float (IEEE 754 double), and the result is the
  integer closest to that float. The result can be arbitrarily large.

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
    {number, _rest} =
      value
      |> String.trim()
      |> add_leading_zero()
      |> Float.parse()

    # Kernel.round/1 rounds ties away from zero.
    round(number)
  end

  # Float.parse/1 needs a digit before the decimal point.
  defp add_leading_zero("." <> _ = text), do: "0" <> text
  defp add_leading_zero("-." <> rest), do: "-0." <> rest
  defp add_leading_zero("+." <> rest), do: "0." <> rest
  defp add_leading_zero(text), do: text
end
