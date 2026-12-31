defmodule Solution do
  @doc """
  Checks whether two strings of parentheses can be concatenated, in some order,
  to form a good string.

  `strings` is a list of two strings, both consisting of open parentheses `"("`
  or close parentheses `")"` only.

  A string is considered to be good if and only if all of its parentheses are
  balanced. For example, the string `"(())()"` is good, while the string
  `"())"` is not.

  Returns `"Yes"` if there is a way to make a good string, and `"No"` otherwise.

  ## Examples

      iex> Solution.match_parens(["()(", ")"])
      "Yes"

      iex> Solution.match_parens([")", ")"])
      "No"

  """
  @spec match_parens([String.t()]) :: String.t()
  def match_parens(strings) do
    [first, second] = strings

    if balanced?(first <> second, 0) or balanced?(second <> first, 0) do
      "Yes"
    else
      "No"
    end
  end

  defp balanced?("", depth), do: depth == 0
  defp balanced?("(" <> rest, depth), do: balanced?(rest, depth + 1)
  defp balanced?(")" <> _rest, 0), do: false
  defp balanced?(")" <> rest, depth), do: balanced?(rest, depth - 1)
end
