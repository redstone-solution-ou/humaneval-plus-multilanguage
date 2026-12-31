defmodule Solution do
  @vowels ~w(a e i o u A E I O U)

  @doc """
  You are given a word. Your task is to find the closest vowel that stands between
  two consonants from the right side of the word (case sensitive).

  Vowels at the beginning and at the end don't count. Return an empty string if you
  didn't find any vowel that meets the above condition.

  You may assume that the given string contains English letters only.

  ## Examples

      iex> Solution.get_closest_vowel("yogurt")
      "u"

      iex> Solution.get_closest_vowel("FULL")
      "U"

      iex> Solution.get_closest_vowel("quick")
      ""

      iex> Solution.get_closest_vowel("ab")
      ""

  """
  @spec get_closest_vowel(String.t()) :: String.t()
  def get_closest_vowel(word) do
    word
    |> String.codepoints()
    |> Enum.reverse()
    |> find_vowel()
  end

  defp find_vowel([right, middle, left | _] = letters) do
    if middle in @vowels and right not in @vowels and left not in @vowels do
      middle
    else
      find_vowel(tl(letters))
    end
  end

  defp find_vowel(_letters), do: ""
end
