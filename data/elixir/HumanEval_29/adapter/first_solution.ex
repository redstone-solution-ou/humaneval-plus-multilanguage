defmodule Solution do
  @doc """
  Filters a list of strings, keeping only the ones that start with the given prefix.

  The kept strings stay in their original order, and duplicates are kept.
  Every string starts with the empty prefix `""`.

  Strings may contain non-ASCII text. A character is a Unicode code point,
  not a byte or a UTF-16 unit, and strings are compared code point by code
  point, without Unicode normalization.

  ## Examples

      iex> Solution.filter_by_prefix([], "a")
      []

      iex> Solution.filter_by_prefix(["abc", "bcd", "cde", "array"], "a")
      ["abc", "array"]

  """
  @spec filter_by_prefix([String.t()], String.t()) :: [String.t()]
  def filter_by_prefix(strings, prefix) do
    Enum.filter(strings, &String.starts_with?(&1, prefix))
  end
end
