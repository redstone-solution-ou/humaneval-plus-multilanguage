defmodule Solution do
  @doc """
  Returns 2^n modulo `p` (be aware of numerics).

  ## Examples

      iex> Solution.modp(3, 5)
      3

      iex> Solution.modp(1101, 101)
      2

      iex> Solution.modp(0, 101)
      1

      iex> Solution.modp(3, 11)
      8

      iex> Solution.modp(100, 101)
      1

  """
  @spec modp(non_neg_integer(), pos_integer()) :: non_neg_integer()
  def modp(n, p) do
    raise "not implemented"
  end
end
