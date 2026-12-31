defmodule Solution do
  @doc ~S"""
  Returns `text` without its vowels.

  ## Examples

      iex> Solution.remove_vowels("")
      ""

      iex> Solution.remove_vowels("abcdef\nghijklm")
      "bcdf\nghjklm"

      iex> Solution.remove_vowels("abcdef")
      "bcdf"

      iex> Solution.remove_vowels("aaaaa")
      ""

      iex> Solution.remove_vowels("aaBAA")
      "B"

      iex> Solution.remove_vowels("zbcd")
      "zbcd"

  """
  @spec remove_vowels(String.t()) :: String.t()
  def remove_vowels(text) do
    String.replace(text, ["a", "e", "i", "o", "u", "A", "E", "I", "O", "U"], "")
  end
end
