defmodule Solution do
  @doc """
  I think we all remember that feeling when the result of some long-awaited
  event is finally known. The feelings and thoughts you have at that moment are
  definitely worth noting down and comparing.

  Your task is to determine if a person correctly guessed the results of a
  number of matches. You are given two lists of scores and guesses of equal
  length, where each position corresponds to a match.

  Return a list of the same length denoting how far off each guess was. If the
  person guessed correctly, the value is 0, and if not, the value is the
  absolute difference between the guess and the score.

  ## Examples

      iex> Solution.compare([1, 2, 3, 4, 5, 1], [1, 2, 3, 4, 2, -2])
      [0, 0, 0, 0, 3, 3]

      iex> Solution.compare([0, 5, 0, 0, 0, 4], [4, 1, 1, 0, 0, -2])
      [4, 4, 1, 0, 0, 6]

  """
  @spec compare([integer()], [integer()]) :: [non_neg_integer()]
  def compare(game, guess) do
    Enum.zip_with(game, guess, fn score, predicted -> abs(score - predicted) end)
  end
end
