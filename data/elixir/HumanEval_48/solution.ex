defmodule Solution do
  @doc """
  Checks whether the given string is a palindrome.

  The string is compared code point by code point.

  ## Examples

      iex> Solution.palindrome?("")
      true

      iex> Solution.palindrome?("aba")
      true

      iex> Solution.palindrome?("aaaaa")
      true

      iex> Solution.palindrome?("zbcd")
      false

  """
  @spec palindrome?(String.t()) :: boolean()
  def palindrome?(text) do
    codepoints = String.codepoints(text)
    codepoints == Enum.reverse(codepoints)
  end
end
