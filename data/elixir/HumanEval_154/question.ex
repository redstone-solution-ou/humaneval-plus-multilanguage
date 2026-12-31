defmodule Solution do
  @doc """
  You are given 2 words. Returns `true` if the second word or any of its
  rotations is a substring of the first word, and `false` otherwise.

  ## Examples

      iex> Solution.cycpattern?("abcd", "abd")
      false

      iex> Solution.cycpattern?("hello", "ell")
      true

      iex> Solution.cycpattern?("whassup", "psus")
      false

      iex> Solution.cycpattern?("abab", "baa")
      true

      iex> Solution.cycpattern?("efef", "eeff")
      false

      iex> Solution.cycpattern?("himenss", "simen")
      true

  """
  @spec cycpattern?(String.t(), String.t()) :: boolean()
  def cycpattern?(word, pattern) do
    raise "not implemented"
  end
end
