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
    text = String.trim(value)

    case Regex.run(~r/\A([+-]?)(\d*)(?:\.(\d*))?\z/, text) do
      [_, sign | parts] ->
        # Exact decimal arithmetic: no float, so no digit is lost.
        whole = parts |> Enum.at(0, "") |> to_integer()
        fraction = Enum.at(parts, 1, "")

        magnitude =
          case fraction do
            <<digit, _rest::binary>> when digit >= ?5 -> whole + 1
            _ -> whole
          end

        if sign == "-", do: -magnitude, else: magnitude

      nil ->
        # Other notations (for example an exponent) are read as a float.
        {number, _rest} = Float.parse(text)
        round(number)
    end
  end

  defp to_integer(""), do: 0
  defp to_integer(digits), do: String.to_integer(digits)
end
