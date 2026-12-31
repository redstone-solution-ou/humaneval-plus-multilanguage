defmodule Solution do
  @doc """
  Checks if two words have the same characters.

  ## Examples

      iex> Solution.same_chars?("eabcdzzzz", "dddzzzzzzzddeddabc")
      true

      iex> Solution.same_chars?("abcd", "dddddddabc")
      true

      iex> Solution.same_chars?("dddddddabc", "abcd")
      true

      iex> Solution.same_chars?("eabcd", "dddddddabc")
      false

      iex> Solution.same_chars?("abcd", "dddddddabce")
      false

      iex> Solution.same_chars?("eabcdzzzz", "dddzzzzzzzddddabc")
      false

  """
  @spec same_chars?(String.t(), String.t()) :: boolean()
  def same_chars?(s0, s1) do
    raise "not implemented"
  end
end
