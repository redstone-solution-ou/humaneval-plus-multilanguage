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
    String.split(s, separators(), trim: true)
  end

  # Commas and every Unicode whitespace character, including the no-break
  # spaces and the ASCII separators, which String.split/1 does not split on.
  defp separators do
    ~r/[,\x{09}-\x{0D}\x{1C}-\x{20}\x{85}\x{A0}\x{1680}\x{2000}-\x{200A}\x{2028}\x{2029}\x{202F}\x{205F}\x{3000}]+/u
  end
end
