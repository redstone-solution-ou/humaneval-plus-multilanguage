defmodule Solution do
  @doc """
  `brackets` is a string of "<" and ">".
  Returns `true` if every opening bracket has a corresponding closing bracket,
  and `false` otherwise.

  ## Examples

      iex> Solution.correct_bracketing("<")
      false

      iex> Solution.correct_bracketing("<>")
      true

      iex> Solution.correct_bracketing("<<><>>")
      true

      iex> Solution.correct_bracketing("><<>")
      false

  """
  @spec correct_bracketing(String.t()) :: boolean()
  def correct_bracketing(brackets) do
    balanced?(brackets, 0)
  end

  defp balanced?(<<>>, depth), do: depth == 0
  defp balanced?(<<"<", rest::binary>>, depth), do: balanced?(rest, depth + 1)
  defp balanced?(<<">", _rest::binary>>, 0), do: false
  defp balanced?(<<">", rest::binary>>, depth), do: balanced?(rest, depth - 1)
  defp balanced?(<<_other::utf8, rest::binary>>, depth), do: balanced?(rest, depth)
end
