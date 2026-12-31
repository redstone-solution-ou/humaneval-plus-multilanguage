defmodule Solution do
  @doc """
  Accepts a list of strings, deletes the strings that have odd lengths from it,
  and returns the resulting list in sorted order.

  The list is always a list of strings and never a list of numbers, and it may
  contain duplicates.

  The order of the list should be ascending by the length of each word (its
  number of code points), and you should return the list sorted by that rule.
  If two words have the same length, sort them alphabetically.

  The function should return a list of strings in sorted order.
  You may assume that all words will have the same length.

  ## Examples

      iex> Solution.sorted_list_sum(["aa", "a", "aaa"])
      ["aa"]

      iex> Solution.sorted_list_sum(["ab", "a", "aaa", "cd"])
      ["ab", "cd"]

  """
  @spec sorted_list_sum([String.t()]) :: [String.t()]
  def sorted_list_sum(lst) do
    lst
    |> Enum.filter(fn word -> rem(word_length(word), 2) == 0 end)
    |> Enum.sort_by(fn word -> {word_length(word), word} end)
  end

  defp word_length(word), do: word |> String.codepoints() |> length()
end
