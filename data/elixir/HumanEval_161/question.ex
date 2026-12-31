defmodule Solution do
  @doc """
  Swaps the case of every letter of the string `s`: a lowercase letter becomes
  uppercase and an uppercase letter becomes lowercase. All other characters are
  kept as they are.

  If the string contains no letters, returns the string reversed.

  The string may contain non-ASCII text. A character is a Unicode code point,
  not a byte or a grapheme cluster: each code point is converted on its own, and
  the reversal reverses the order of the code points. A letter is a code point of
  the Unicode category L (letter). A letter that is neither lowercase nor
  uppercase is kept as it is, but it still counts as a letter. The full Unicode
  case mappings apply, so one letter can become several (`"ß"` becomes `"SS"`).

  ## Examples

      iex> Solution.solve("1234")
      "4321"

      iex> Solution.solve("ab")
      "AB"

      iex> Solution.solve("#a@C")
      "#A@c"

  """
  @spec solve(String.t()) :: String.t()
  def solve(s) do
    raise "not implemented"
  end
end
