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
    raise "not implemented"
  end
end
