defmodule Solution do
  @doc """
  Returns a string containing the space-delimited numbers from 0 up to `n`, inclusive.

  ## Examples

      iex> Solution.string_sequence(0)
      "0"

      iex> Solution.string_sequence(5)
      "0 1 2 3 4 5"

  """
  @spec string_sequence(non_neg_integer()) :: String.t()
  def string_sequence(n) do
    Enum.map_join(0..n//1, " ", &Integer.to_string/1)
  end
end
