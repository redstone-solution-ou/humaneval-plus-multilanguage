defmodule Solution do
  @doc """
  Finds how many times a given substring can be found in the original string.
  Overlapping occurrences are counted.

  ## Examples

      iex> Solution.how_many_times("", "a")
      0

      iex> Solution.how_many_times("aaa", "a")
      3

      iex> Solution.how_many_times("aaaa", "aa")
      3

  """
  @spec how_many_times(String.t(), String.t()) :: non_neg_integer()
  def how_many_times(string, substring) do
    raise "not implemented"
  end
end
