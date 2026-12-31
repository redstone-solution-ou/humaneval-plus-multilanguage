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
    raise "not implemented"
  end
end
