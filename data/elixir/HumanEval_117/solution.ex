defmodule Solution do
  @doc """
  Given a string `s` and a natural number `n`, returns a list of all words from
  `s` that contain exactly `n` consonants, in the order in which these words
  appear in `s`.

  If the string `s` is empty, the function returns an empty list.

  Note: you may assume the input string contains only letters and spaces.

  ## Examples

      iex> Solution.select_words("Mary had a little lamb", 4)
      ["little"]

      iex> Solution.select_words("Mary had a little lamb", 3)
      ["Mary", "lamb"]

      iex> Solution.select_words("simple white space", 2)
      []

      iex> Solution.select_words("Hello world", 4)
      ["world"]

      iex> Solution.select_words("Uncle sam", 3)
      ["Uncle"]

  """
  @spec select_words(String.t(), non_neg_integer()) :: [String.t()]
  def select_words(s, n) do
    s
    |> String.split()
    |> Enum.filter(fn word -> count_consonants(word) == n end)
  end

  defp count_consonants(word) do
    word
    |> String.downcase()
    |> String.codepoints()
    |> Enum.count(fn char -> char not in ["a", "e", "i", "o", "u"] end)
  end
end
