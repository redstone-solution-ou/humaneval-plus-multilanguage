defmodule Solution do
  @doc """
  You'll be given a string of words, and your task is to count the number
  of boredoms. A boredom is a sentence that starts with the word "I".
  Sentences are delimited by ".", "?" or "!".

  ## Examples

      iex> Solution.is_bored("Hello world")
      0

      iex> Solution.is_bored("The sky is blue. The sun is shining. I love this weather")
      1

  """
  @spec is_bored(String.t()) :: non_neg_integer()
  def is_bored(text) do
    # A sentence is taken without the whitespace around it.
    ~r/[\s\x{1c}-\x{1f}\x{85}]*[.?!][\s\x{1c}-\x{1f}\x{85}]*/u
    |> Regex.split(String.replace(text, ~r/\A[\s\x{1c}-\x{1f}\x{85}]+|[\s\x{1c}-\x{1f}\x{85}]+\z/u, ""))
    |> Enum.count(&String.starts_with?(&1, "I "))
  end
end
