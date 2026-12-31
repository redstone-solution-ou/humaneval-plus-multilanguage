defmodule Solution do
  @moduledoc false

  @doc """
  Concatenates a list of strings into a single string.

  The strings are UTF-8 binaries and may contain non-ASCII text. A character
  is a Unicode code point, not a byte or a UTF-16 unit. The code points of the
  result are exactly those of the input strings, in order, without any
  normalization.

  ## Examples

      iex> Solution.concatenate([])
      ""

      iex> Solution.concatenate(["a", "b", "c"])
      "abc"

  """
  @spec concatenate([String.t()]) :: String.t()
  def concatenate(strings) do
    raise "not implemented"
  end
end
