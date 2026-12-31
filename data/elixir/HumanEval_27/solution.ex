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
    string
    |> String.codepoints()
    |> flip(false, [])
    |> Enum.reverse()
    |> IO.iodata_to_binary()
  end

  # `after_cased` tells whether the last character that is not case-ignorable
  # is a cased one.
  defp flip([], _after_cased, acc), do: acc

  defp flip(["Σ" | rest], after_cased, acc) do
    sigma = if after_cased and not before_cased?(rest), do: "ς", else: "σ"
    flip(rest, true, [sigma | acc])
  end

  defp flip([char | rest], after_cased, acc) do
    after_cased = if case_ignorable?(char), do: after_cased, else: cased?(char)
    flip(rest, after_cased, [flip_char(char) | acc])
  end

  defp flip_char(char) do
    up = String.upcase(char)
    down = String.downcase(char)

    cond do
      up == char -> down
      down == char -> up
      # Titlecase characters differ from both of their mappings.
      true -> char
    end
  end

  defp before_cased?(chars) do
    case Enum.drop_while(chars, &case_ignorable?/1) do
      [] -> false
      [char | _] -> cased?(char)
    end
  end

  defp cased?(char) do
    String.upcase(char) != char or String.downcase(char) != char or
      Regex.match?(~r/^[\p{Lu}\p{Ll}\p{Lt}\x{AA}\x{BA}]/u, char)
  end

  defp case_ignorable?(char) do
    Regex.match?(
      ~r/^[\p{Mn}\p{Me}\p{Cf}\p{Lm}\p{Sk}\x{27}\x{2E}\x{3A}\x{B7}\x{387}\x{55F}\x{5F4}\x{2018}\x{2019}\x{2024}\x{2027}\x{FE13}\x{FE52}\x{FE55}\x{FF07}\x{FF0E}\x{FF1A}]/u,
      char
    )
  end
end
