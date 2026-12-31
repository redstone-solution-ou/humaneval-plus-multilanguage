defmodule Solution do
  @doc """
  Tests whether the given string is a palindrome.

  The characters of the string are its Unicode code points.
  """
  @spec palindrome?(String.t()) :: boolean()
  def palindrome?(string) do
    codepoints = String.codepoints(string)
    codepoints == Enum.reverse(codepoints)
  end

  @doc """
  Finds the shortest palindrome that begins with the supplied string.

  The characters of the string are its Unicode code points.

  The idea of the algorithm is simple:

    * Find the longest suffix of the supplied string that is a palindrome.
    * Append to the end of the string the reverse of the prefix that comes
      before the palindromic suffix.

  ## Examples

      iex> Solution.make_palindrome("")
      ""

      iex> Solution.make_palindrome("cat")
      "catac"

      iex> Solution.make_palindrome("cata")
      "catac"

  """
  @spec make_palindrome(String.t()) :: String.t()
  def make_palindrome(string) do
    string <> reversed_prefix(string, "")
  end

  # Drops code points from the front until the rest is a palindrome, and
  # returns the dropped code points in reverse order.
  defp reversed_prefix(string, acc) do
    if palindrome?(string) do
      acc
    else
      <<char::utf8, rest::binary>> = string
      reversed_prefix(rest, <<char::utf8, acc::binary>>)
    end
  end
end
