defmodule Solution do
  @doc """
  Separates a string that contains multiple groups of nested parentheses into
  a list of strings, one for each group.

  Separate groups are balanced (each open parenthesis is properly closed) and
  are not nested within each other. Any spaces in the input string are ignored.

  ## Examples

      iex> Solution.separate_paren_groups("( ) (( )) (( )( ))")
      ["()", "(())", "(()())"]

  """
  @spec separate_paren_groups(String.t()) :: [String.t()]
  def separate_paren_groups(paren_string) do
    raise "not implemented"
  end
end
