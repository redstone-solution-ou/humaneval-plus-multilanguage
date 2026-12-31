defmodule Solution do
  @doc ~S"""
  Returns the length of the given string.

  The length is the number of Unicode code points, not the number of bytes
  or of grapheme clusters.

  ## Examples

      iex> Solution.strlen("")
      0

      iex> Solution.strlen("abc")
      3

  """
  @spec strlen(String.t()) :: non_neg_integer()
  def strlen(string) do
    string
    |> String.codepoints()
    |> length()
  end
end
