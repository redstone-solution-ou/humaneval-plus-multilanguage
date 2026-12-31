defmodule Solution do
  @doc """
  Takes a string that holds multiple groups of nested parentheses separated by
  spaces. For each group, returns the deepest level of nesting of parentheses.

  For example, `(()())` has a maximum of two levels of nesting, while `((()))`
  has three.

  ## Examples

      iex> Solution.parse_nested_parens("(()()) ((())) () ((())()())")
      [2, 3, 1, 3]

  """
  @spec parse_nested_parens(String.t()) :: [non_neg_integer()]
  def parse_nested_parens(paren_string) do
    raise "not implemented"
  end
end
