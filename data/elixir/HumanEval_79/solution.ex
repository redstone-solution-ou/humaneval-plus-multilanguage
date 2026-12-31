defmodule Solution do
  @doc """
  Converts a non-negative integer, given in decimal form, to binary format.

  Returns a string in which each character represents a binary digit, so each
  one is `"0"` or `"1"`.

  There is an extra couple of characters, `"db"`, at the beginning and at the
  end of the string. The extra characters are there to help with the format.

  ## Examples

      iex> Solution.decimal_to_binary(15)
      "db1111db"

      iex> Solution.decimal_to_binary(32)
      "db100000db"

  """
  @spec decimal_to_binary(non_neg_integer()) :: String.t()
  def decimal_to_binary(decimal) do
    "db" <> Integer.to_string(decimal, 2) <> "db"
  end
end
