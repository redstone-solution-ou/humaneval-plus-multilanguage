defmodule Solution do
  @numerals [
    {1000, "m"},
    {900, "cm"},
    {500, "d"},
    {400, "cd"},
    {100, "c"},
    {90, "xc"},
    {50, "l"},
    {40, "xl"},
    {10, "x"},
    {9, "ix"},
    {5, "v"},
    {4, "iv"},
    {1, "i"}
  ]

  @doc """
  Given a positive integer, returns its Roman numeral equivalent as a
  lowercase string.

  Restrictions: `1 <= number <= 1000`

  ## Examples

      iex> Solution.int_to_mini_roman(19)
      "xix"

      iex> Solution.int_to_mini_roman(152)
      "clii"

      iex> Solution.int_to_mini_roman(426)
      "cdxxvi"

  """
  @spec int_to_mini_roman(pos_integer()) :: String.t()
  def int_to_mini_roman(number) do
    {parts, 0} =
      Enum.map_reduce(@numerals, number, fn {value, symbol}, rest ->
        {String.duplicate(symbol, div(rest, value)), rem(rest, value)}
      end)

    Enum.join(parts)
  end
end
