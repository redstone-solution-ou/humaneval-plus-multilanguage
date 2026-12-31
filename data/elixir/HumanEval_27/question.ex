defmodule Solution do
  @doc """
  For a given string, flips lowercase characters to uppercase and uppercase
  characters to lowercase.

  A character is a Unicode code point, not a byte or a grapheme. All other
  characters, titlecase ones such as "ǅ" included, stay unchanged.

  The full Unicode case mappings apply, so one character can become several
  ("ß" becomes "SS"). An uppercase sigma "Σ" becomes the final form "ς" at the
  end of a word (the Unicode Final_Sigma condition, checked in the original
  string), and "σ" elsewhere.

  ## Examples

      iex> Solution.flip_case("Hello")
      "hELLO"

  """
  @spec flip_case(String.t()) :: String.t()
  def flip_case(string) do
    raise "not implemented"
  end
end
