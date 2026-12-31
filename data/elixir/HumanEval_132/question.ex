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
    raise "not implemented"
  end
end
