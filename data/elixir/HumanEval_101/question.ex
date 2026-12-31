defmodule Solution do
  @doc """
  Splits a string of words separated by commas or spaces into a list of the words.

  Any whitespace character counts as a space. Consecutive separators, as well as
  leading and trailing ones, never produce empty words.

  ## Examples

      iex> Solution.words_string("Hi, my name is John")
      ["Hi", "my", "name", "is", "John"]

      iex> Solution.words_string("One, two, three, four, five, six")
      ["One", "two", "three", "four", "five", "six"]

  """
  @spec words_string(String.t()) :: [String.t()]
  def words_string(s) do
    raise "not implemented"
  end
end
