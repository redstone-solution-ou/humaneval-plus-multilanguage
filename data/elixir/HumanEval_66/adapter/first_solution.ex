defmodule Solution do
  @doc """
  Takes a string as input and returns the sum of the character codes
  (ASCII codes, or code points in general) of its uppercase characters only.

  ## Examples

      iex> Solution.digit_sum("")
      0

      iex> Solution.digit_sum("abAB")
      131

      iex> Solution.digit_sum("abcCd")
      67

      iex> Solution.digit_sum("helloE")
      69

      iex> Solution.digit_sum("woArBld")
      131

      iex> Solution.digit_sum("aAaaaXa")
      153

  """
  @spec digit_sum(String.t()) :: non_neg_integer()
  def digit_sum(s) do
    s
    |> String.codepoints()
    |> Enum.filter(&upper?/1)
    |> Enum.map(fn <<code::utf8>> -> code end)
    |> Enum.sum()
  end

  defp upper?(<<code>>), do: code in ?A..?Z

  defp upper?(char) do
    (String.upcase(char) == char and String.downcase(char) != char) or
      String.match?(char, ~r/\p{Lu}/u)
  end
end
