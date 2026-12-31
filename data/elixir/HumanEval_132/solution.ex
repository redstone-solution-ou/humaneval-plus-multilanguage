defmodule Solution do
  @doc """
  Takes a string that contains only square brackets.

  Returns `true` if and only if there is a valid subsequence of brackets
  where at least one bracket in the subsequence is nested.

  ## Examples

      iex> Solution.nested?("[[]]")
      true

      iex> Solution.nested?("[]]]]]]][[[[[]")
      false

      iex> Solution.nested?("[][]")
      false

      iex> Solution.nested?("[]")
      false

      iex> Solution.nested?("[[][]]")
      true

      iex> Solution.nested?("[[]][[")
      true

  """
  @spec nested?(String.t()) :: boolean()
  def nested?(string) do
    # A subsequence need not be contiguous: the string has a nested valid
    # subsequence exactly when it has the subsequence "[[]]", that is, two
    # closing brackets after its second opening bracket.
    string
    |> String.codepoints()
    |> Enum.drop_while(&(&1 != "["))
    |> Enum.drop(1)
    |> Enum.drop_while(&(&1 != "["))
    |> Enum.count(&(&1 == "]"))
    |> Kernel.>=(2)
  end
end
