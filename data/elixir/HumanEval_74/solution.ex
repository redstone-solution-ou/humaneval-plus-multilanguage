defmodule Solution do
  @doc """
  Accepts two lists of strings and returns the list whose strings have, in
  total, fewer characters than the strings of the other list.

  If the two lists have the same number of characters, returns the first list.

  A character is a Unicode code point, not a byte, a UTF-16 unit or a grapheme
  cluster.

  ## Examples

      iex> Solution.total_match([], [])
      []

      iex> Solution.total_match(["hi", "admin"], ["hI", "Hi"])
      ["hI", "Hi"]

      iex> Solution.total_match(["hi", "admin"], ["hi", "hi", "admin", "project"])
      ["hi", "admin"]

      iex> Solution.total_match(["hi", "admin"], ["hI", "hi", "hi"])
      ["hI", "hi", "hi"]

      iex> Solution.total_match(["4"], ["1", "2", "3", "4", "5"])
      ["4"]

  """
  @spec total_match([String.t()], [String.t()]) :: [String.t()]
  def total_match(lst1, lst2) do
    if total_chars(lst1) <= total_chars(lst2), do: lst1, else: lst2
  end

  defp total_chars(strings) do
    Enum.reduce(strings, 0, fn string, total ->
      total + length(String.codepoints(string))
    end)
  end
end
