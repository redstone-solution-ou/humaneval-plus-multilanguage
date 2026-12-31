defmodule Solution do
  @doc """
  Splits a string of words into a list of words.

    * If `txt` contains a space, returns the list of its words, split on
      whitespace.
    * Otherwise, if `txt` contains a comma, returns the list of its words, split
      on commas (and on any other whitespace that is present).
    * Otherwise, returns the number of lower-case letters (`a` to `z`) that have
      an odd position in the alphabet, where `a` is at position 0, `b` is at
      position 1, ... and `z` is at position 25.

  The list of words never contains empty strings.

  ## Examples

      iex> Solution.split_words("Hello world!")
      ["Hello", "world!"]

      iex> Solution.split_words("Hello,world!")
      ["Hello", "world!"]

      iex> Solution.split_words("abcdef")
      3

  """
  @spec split_words(String.t()) :: [String.t()] | non_neg_integer()
  def split_words(txt) do
    cond do
      String.contains?(txt, " ") ->
        String.split(txt)

      String.contains?(txt, ",") ->
        txt |> String.replace(",", " ") |> String.split()

      true ->
        txt |> String.to_charlist() |> Enum.count(&odd_lowercase?/1)
    end
  end

  defp odd_lowercase?(char), do: char in ?a..?z and rem(char - ?a, 2) == 1
end
