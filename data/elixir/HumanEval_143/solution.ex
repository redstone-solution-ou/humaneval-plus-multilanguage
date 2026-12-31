defmodule Solution do
  @doc """
  Returns a string with the words of `sentence` whose lengths are prime numbers.

  `sentence` is a string that contains some words separated by a space. The
  words in the returned string are also separated by a space, and they keep
  the order that they have in the original sentence.

  ## Examples

      iex> Solution.words_in_sentence("This is a test")
      "is"

      iex> Solution.words_in_sentence("lets go for swimming")
      "go for"

  ## Constraints

    * `1 <= String.length(sentence) <= 100`
    * `sentence` contains only letters and the spaces between the words

  """
  @spec words_in_sentence(String.t()) :: String.t()
  def words_in_sentence(sentence) do
    sentence
    |> String.split()
    |> Enum.filter(fn word -> word |> String.codepoints() |> length() |> prime?() end)
    |> Enum.join(" ")
  end

  defp prime?(n) when n < 2, do: false
  defp prime?(n), do: Enum.all?(2..(n - 1)//1, fn d -> rem(n, d) != 0 end)
end
