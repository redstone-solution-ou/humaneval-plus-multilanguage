defmodule Solution do
  @doc """
  Splits a string of words into a list of words.

    * If `txt` contains whitespace, returns the list of its words, split on
      whitespace.
    * Otherwise, if `txt` contains a comma, returns the list of its words, split
      on commas `,`.
    * Otherwise, returns the number of lower-case letters that have an odd
      order in the alphabet, where `a` has order 0, `b` has order 1, ... and
      `z` has order 25.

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
    raise "not implemented"
  end
end
