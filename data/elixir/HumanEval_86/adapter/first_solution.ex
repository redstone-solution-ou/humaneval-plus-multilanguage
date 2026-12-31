defmodule Solution do
  @doc """
  Takes a string and returns an ordered version of it.

  The ordered version of a string is a string where all words (separated by
  spaces) are replaced by a new word whose characters are arranged in
  ascending order based on their ASCII value.

  Note: the order of the words and the blank spaces in the sentence must be
  kept.

  ## Examples

      iex> Solution.anti_shuffle("Hi")
      "Hi"

      iex> Solution.anti_shuffle("hello")
      "ehllo"

      iex> Solution.anti_shuffle("Hello World!!!")
      "Hello !!!Wdlor"

  """
  @spec anti_shuffle(String.t()) :: String.t()
  def anti_shuffle(s) do
    s
    |> String.split(" ")
    |> Enum.map_join(" ", &sort_word/1)
  end

  defp sort_word(word) do
    word
    |> String.codepoints()
    |> Enum.sort()
    |> Enum.join()
  end
end
