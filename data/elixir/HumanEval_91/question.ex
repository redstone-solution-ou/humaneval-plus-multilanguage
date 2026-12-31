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
    raise "not implemented"
  end
end
