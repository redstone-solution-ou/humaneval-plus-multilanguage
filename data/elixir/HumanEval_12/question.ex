defmodule Solution do
  @doc """
  Returns the longest string of the list `strings`.

  If several strings share the greatest length, returns the first one of them.
  Returns `nil` if the list is empty.

  The length of a string is its number of Unicode code points (not bytes,
  UTF-16 units or grapheme clusters).

  ## Examples

      iex> Solution.longest([])
      nil

      iex> Solution.longest(["a", "b", "c"])
      "a"

      iex> Solution.longest(["a", "bb", "ccc"])
      "ccc"

  """
  @spec longest([String.t()]) :: String.t() | nil
  def longest(strings) do
    raise "not implemented"
  end
end
