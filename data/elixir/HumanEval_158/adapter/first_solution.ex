defmodule Solution do
  @doc """
  Returns the word with the maximum number of unique characters.

  `words` is a list of different strings. If several strings have the maximum
  number of unique characters, returns the one that comes first in
  lexicographical order.

  ## Examples

      iex> Solution.find_max(["name", "of", "string"])
      "string"

      iex> Solution.find_max(["name", "enam", "game"])
      "enam"

      iex> Solution.find_max(["aaaaaaa", "bb", "cc"])
      "aaaaaaa"

  """
  @spec find_max([String.t()]) :: String.t()
  def find_max(words) do
    Enum.min_by(words, fn word -> {-unique_count(word), word} end)
  end

  defp unique_count(word) do
    word
    |> String.codepoints()
    |> MapSet.new()
    |> MapSet.size()
  end
end
