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
    paren_string
    |> String.split(" ", trim: true)
    |> Enum.map(&max_depth(&1, 0, 0))
  end

  defp max_depth(<<"(", rest::binary>>, depth, deepest),
    do: max_depth(rest, depth + 1, max(deepest, depth + 1))

  defp max_depth(<<")", rest::binary>>, depth, deepest),
    do: max_depth(rest, depth - 1, deepest)

  defp max_depth(<<_, rest::binary>>, depth, deepest),
    do: max_depth(rest, depth, deepest)

  defp max_depth(<<>>, _depth, deepest), do: deepest
end
