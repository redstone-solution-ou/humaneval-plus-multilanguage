defmodule Solution do
  @doc """
  Given a string `s`, counts the uppercase vowels at even indices.

  Indices are zero-based and count the characters (code points) of the string.

  ## Examples

      iex> Solution.count_upper("aBCdEf")
      1

      iex> Solution.count_upper("abcdefg")
      0

      iex> Solution.count_upper("dBBE")
      0

  """
  @spec count_upper(String.t()) :: non_neg_integer()
  def count_upper(s) do
    s
    |> String.codepoints()
    |> Enum.take_every(2)
    |> Enum.count(&(&1 in ["A", "E", "I", "O", "U"]))
  end
end
