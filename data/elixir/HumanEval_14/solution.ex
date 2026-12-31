defmodule Solution do
  @doc """
  Returns the list of all prefixes of `string`, from shortest to longest.

  The empty prefix is not included. A character is a Unicode code point
  (not a byte, a UTF-16 unit or a grapheme cluster), so each prefix is one
  code point longer than the previous one.

  ## Examples

      iex> Solution.all_prefixes("abc")
      ["a", "ab", "abc"]

  """
  @spec all_prefixes(String.t()) :: [String.t()]
  def all_prefixes(string) do
    string
    |> String.codepoints()
    |> Enum.scan(fn char, prefix -> prefix <> char end)
  end
end
