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
    chars = String.codepoints(s)

    if Enum.any?(chars, &letter?/1) do
      Enum.map_join(chars, fn char ->
        if letter?(char), do: swap_case(char), else: char
      end)
    else
      chars |> Enum.reverse() |> Enum.join()
    end
  end

  defp letter?(char), do: String.match?(char, ~r/\p{L}/u)

  defp swap_case(char) do
    down = String.downcase(char)
    up = String.upcase(char)

    cond do
      # A titlecase letter differs from both forms: it is neither lower nor upper.
      down != char and up != char -> char
      down != char -> down
      true -> up
    end
  end
end
