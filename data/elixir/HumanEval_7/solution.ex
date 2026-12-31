defmodule Solution do
  @doc """
  Filters the given list of strings, keeping only those that contain the given substring.

  ## Examples

      iex> Solution.filter_by_substring([], "a")
      []

      iex> Solution.filter_by_substring(["abc", "bacd", "cde", "array"], "a")
      ["abc", "bacd", "array"]

  """
  @spec filter_by_substring([String.t()], String.t()) :: [String.t()]
  def filter_by_substring(strings, substring) do
    Enum.filter(strings, &String.contains?(&1, substring))
  end
end
