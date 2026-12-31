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
    chars = String.codepoints(pattern)
    last = max(length(chars) - 1, 0)

    Enum.any?(0..last, fn shift ->
      String.contains?(word, rotate(chars, shift))
    end)
  end

  defp rotate(chars, shift) do
    {front, back} = Enum.split(chars, shift)
    Enum.join(back ++ front)
  end
end
