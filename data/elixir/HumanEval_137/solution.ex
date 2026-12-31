defmodule Solution do
  @doc """
  Takes two values, each an integer, a float, or a string representing a real
  number, and returns the larger one in its original type.

  Returns `nil` if the values are equal.

  Note: if a real number is represented as a string, the decimal separator
  might be `.` or `,`.

  ## Examples

      iex> Solution.compare_one(1, 2.5)
      2.5

      iex> Solution.compare_one(1, "2,3")
      "2,3"

      iex> Solution.compare_one("5,1", "6")
      "6"

      iex> Solution.compare_one("1", 1)
      nil

  """
  @spec compare_one(number() | String.t(), number() | String.t()) :: number() | String.t() | nil
  def compare_one(a, b) do
    x = to_number(a)
    y = to_number(b)

    cond do
      x == y -> nil
      x > y -> a
      true -> b
    end
  end

  defp to_number(value) when is_number(value), do: value

  defp to_number(value) when is_binary(value) do
    normalized =
      value
      |> String.trim()
      |> String.replace(",", ".")
      |> add_leading_zero()

    {number, _rest} = Float.parse(normalized)
    number
  end

  # Float.parse/1 needs a digit before the decimal point.
  defp add_leading_zero("." <> rest), do: "0." <> rest
  defp add_leading_zero("-." <> rest), do: "-0." <> rest
  defp add_leading_zero("+." <> rest), do: "0." <> rest
  defp add_leading_zero(text), do: text
end
