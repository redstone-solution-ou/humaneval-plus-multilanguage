defmodule Solution do
  @doc """
  Circularly shifts the digits of the integer `x` to the right by `shift`
  positions and returns the result as a string.

  If `shift` is greater than the number of digits, returns the digits reversed.

  ## Examples

      iex> Solution.circular_shift(12, 1)
      "21"

      iex> Solution.circular_shift(12, 2)
      "12"

  """
  @spec circular_shift(non_neg_integer(), non_neg_integer()) :: String.t()
  def circular_shift(x, shift) do
    raise "not implemented"
  end
end
