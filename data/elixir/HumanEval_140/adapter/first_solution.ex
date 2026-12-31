defmodule Solution do
  @doc """
  Given a string `text`, replaces all spaces in it with underscores. If the
  string has more than 2 consecutive spaces, that whole run of spaces is
  replaced with a single `-` instead.

  Only the space character (U+0020) counts as a space. The string may contain
  non-ASCII text: a character is a Unicode code point, not a byte or a UTF-16
  unit, and all characters other than spaces are kept unchanged.

  ## Examples

      iex> Solution.fix_spaces("Example")
      "Example"

      iex> Solution.fix_spaces("Example 1")
      "Example_1"

      iex> Solution.fix_spaces(" Example 2")
      "_Example_2"

      iex> Solution.fix_spaces(" Example   3")
      "_Example-3"

  """
  @spec fix_spaces(String.t()) :: String.t()
  def fix_spaces(text) do
    text
    |> String.replace(~r/ {3,}/, "-")
    |> String.replace(" ", "_")
  end
end
