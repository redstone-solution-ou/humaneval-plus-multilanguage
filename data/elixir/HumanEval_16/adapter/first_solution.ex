defmodule Solution do
  @doc """
  Given a string, find out how many distinct characters (regardless of case) it consists of.

  A character is a Unicode code point, not a byte or a grapheme cluster.

  To ignore case, the whole string is converted to lowercase with the full Unicode
  mapping, and the distinct code points of the lowercase string are counted. The
  mapping includes the context-sensitive rule for the Greek capital sigma: it becomes
  "ς" at the end of a word and "σ" elsewhere, and these are two distinct characters.

  ## Examples

      iex> Solution.count_distinct_characters("xyzXYZ")
      3

      iex> Solution.count_distinct_characters("Jerry")
      4

  """
  @spec count_distinct_characters(String.t()) :: non_neg_integer()
  def count_distinct_characters(string) do
    string
    |> String.downcase(:greek)
    |> String.codepoints()
    |> MapSet.new()
    |> MapSet.size()
  end
end
