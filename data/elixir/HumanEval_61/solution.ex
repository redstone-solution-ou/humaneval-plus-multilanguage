defmodule Solution do
  @doc """
  `brackets` is a string of "(" and ")".
  Returns `true` if every opening bracket has a corresponding closing bracket.

  ## Examples

      iex> Solution.correct_bracketing("(")
      false

      iex> Solution.correct_bracketing("()")
      true

      iex> Solution.correct_bracketing("(()())")
      true

      iex> Solution.correct_bracketing(")(()")
      false

  """
  @spec correct_bracketing(String.t()) :: boolean()
  def correct_bracketing(brackets) do
    balanced?(brackets, 0)
  end

  defp balanced?("", depth), do: depth == 0
  defp balanced?("(" <> rest, depth), do: balanced?(rest, depth + 1)
  defp balanced?(")" <> _rest, 0), do: false
  defp balanced?(")" <> rest, depth), do: balanced?(rest, depth - 1)
  defp balanced?(<<_::utf8, rest::binary>>, depth), do: balanced?(rest, depth)
end
