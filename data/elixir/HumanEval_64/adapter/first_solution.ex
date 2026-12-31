defmodule Solution do
  @doc """
  Returns the number of vowels in `word`, a string representing a word.

  Vowels in this case are "a", "e", "i", "o" and "u". Here, "y" is also a
  vowel, but only when it is at the end of the given word.

  ## Examples

      iex> Solution.vowels_count("abcde")
      2

      iex> Solution.vowels_count("ACEDY")
      3

  """
  @spec vowels_count(String.t()) :: non_neg_integer()
  def vowels_count(word) do
    count =
      word
      |> String.codepoints()
      |> Enum.count(&vowel?/1)

    if String.ends_with?(word, ["y", "Y"]), do: count + 1, else: count
  end

  defp vowel?(char), do: char in ~w(a e i o u A E I O U)
end
