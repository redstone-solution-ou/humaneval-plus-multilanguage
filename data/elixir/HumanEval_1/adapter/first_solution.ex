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
    paren_string
    |> String.codepoints()
    |> split_groups(0, [], [])
  end

  # `depth` is the current nesting depth, `current` holds the reversed
  # characters of the open group, `groups` holds the reversed finished groups.
  defp split_groups([], _depth, _current, groups), do: Enum.reverse(groups)

  defp split_groups(["(" | rest], depth, current, groups) do
    split_groups(rest, depth + 1, ["(" | current], groups)
  end

  defp split_groups([")" | rest], 1, current, groups) do
    group = [")" | current] |> Enum.reverse() |> Enum.join()
    split_groups(rest, 0, [], [group | groups])
  end

  defp split_groups([")" | rest], depth, current, groups) do
    split_groups(rest, depth - 1, [")" | current], groups)
  end

  defp split_groups([_other | rest], depth, current, groups) do
    split_groups(rest, depth, current, groups)
  end
end
